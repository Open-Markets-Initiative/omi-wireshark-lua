-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Protocol
local omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11 = Proto("Omi.Cboe.CedxDerivatives.MulticastDepthOfBook.Pitch.v1.11", "Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11")

-- Protocol table
local cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Fields
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.algorithmic_indicator = ProtoField.new("Algorithmic Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.algorithmicindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.9")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.algorithmic_trade = ProtoField.new("Algorithmic Trade", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.algorithmictrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.9")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_end_offset = ProtoField.new("Auction End Offset", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionendoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last timestamp")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_id = ProtoField.new("Auction Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionid", ftypes.UINT64, nil, nil, nil, "Day specific identifier assigned to this auction")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_only_price = ProtoField.new("Auction Only Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctiononlyprice", ftypes.DOUBLE, nil, nil, nil, "Uncollared VMIM price")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_opening_type = ProtoField.new("Auction Opening Type", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionopeningtype", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_type = ProtoField.new("Auction Type", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctiontype", ftypes.STRING, nil, nil, nil, "O = Regular Opening")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.benchmark_reference_price_indicator = ProtoField.new("Benchmark Reference Price Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.benchmarkreferencepriceindicator", ftypes.STRING, nil, nil, nil, "MMT Levels 3.5")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.block_volume = ProtoField.new("Block Volume", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.blockvolume", ftypes.UINT32, nil, nil, nil, "Total number of block contracts traded")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.buy_contracts = ProtoField.new("Buy Contracts", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.buycontracts", ftypes.UINT32, nil, nil, nil, "Cumulative buy contracts at the Reference Price and above")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.call_put = ProtoField.new("Call Put", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.callput", ftypes.STRING, nil, nil, nil, "Call/Put")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cancelled_contracts_long = ProtoField.new("Cancelled Contracts Long", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.cancelledcontractslong", ftypes.UINT32, nil, nil, nil, "Number of contracts cancelled")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cancelled_contracts_short = ProtoField.new("Cancelled Contracts Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.cancelledcontractsshort", ftypes.UINT16, nil, nil, nil, "Number of contracts cancelled")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cboe_trade_flags = ProtoField.new("Cboe Trade Flags", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.cboetradeflags", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.close_price = ProtoField.new("Close Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.closeprice", ftypes.DOUBLE, nil, nil, nil, "For futures represents a calculated price based upon VWAP, last traded or mid-point price. For options represents a price provided by an external vendor")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.complex_instrument_id = ProtoField.new("Complex Instrument Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.complexinstrumentid", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.composite_market_bid_price = ProtoField.new("Composite Market Bid Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.compositemarketbidprice", ftypes.DOUBLE, nil, nil, nil, "Bid Price of the prevailing Composite Market")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.composite_market_offer_price = ProtoField.new("Composite Market Offer Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.compositemarketofferprice", ftypes.DOUBLE, nil, nil, nil, "Offer Price of the prevailing Composite Market")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contract_size = ProtoField.new("Contract Size", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.contractsize", ftypes.UINT16, nil, nil, nil, "Contract size of Instrument")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_extended = ProtoField.new("Contracts Extended", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.contractsextended", ftypes.UINT64, nil, nil, nil, "Number of contracts executed")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_long = ProtoField.new("Contracts Long", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.contractslong", ftypes.UINT32, nil, nil, nil, "Number of contracts associated with this order after this modify")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_short = ProtoField.new("Contracts Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.contractsshort", ftypes.UINT16, nil, nil, nil, "Number of contracts associated with this order after this modify")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.crossing_trade = ProtoField.new("Crossing Trade", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.crossingtrade", ftypes.STRING, nil, nil, nil, "MMT Level 3.3")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.currency = ProtoField.new("Currency", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.currency", ftypes.STRING, nil, nil, nil, "Traded currency.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.customer_indicator = ProtoField.new("Customer Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.customerindicator", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.deferral_or_enrichment_type = ProtoField.new("Deferral Or Enrichment Type", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.deferralorenrichmenttype", ftypes.STRING, nil, nil, nil, "MMT Level 4.2")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.duplicative_indicator = ProtoField.new("Duplicative Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.duplicativeindicator", ftypes.STRING, nil, nil, nil, "MMT Level 5")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.ecrp_volume = ProtoField.new("Ecrp Volume", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.ecrpvolume", ftypes.UINT32, nil, nil, nil, "Unused in CEDX")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.ex_cum_dividend = ProtoField.new("Ex Cum Dividend", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.excumdividend", ftypes.STRING, nil, nil, nil, "MMT Level 3.6")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts executed")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_flags = ProtoField.new("Execution Flags", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.executionflags", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_id = ProtoField.new("Execution Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_venue = ProtoField.new("Execution Venue", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.executionvenue", ftypes.STRING, nil, nil, nil, "Always CEDX.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.expiration_date = ProtoField.new("Expiration Date", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.expirationdate", ftypes.UINT32, nil, nil, nil, "Expiration Date of Instrument")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.extended_trade_flags = ProtoField.new("Extended Trade Flags", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.extendedtradeflags", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.high_price = ProtoField.new("High Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.highprice", ftypes.DOUBLE, nil, nil, nil, "Highest trade price or best bid for the day.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.high_price_1 = ProtoField.new("High Price 1", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.highprice1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set if High Price is valid")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.indicative_price = ProtoField.new("Indicative Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.indicativeprice", ftypes.DOUBLE, nil, nil, nil, "Equal to Reference Price")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.is_fast = ProtoField.new("Is Fast", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.isfast", ftypes.UINT8, nil, nil, nil, "LPP obligations")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.issue = ProtoField.new("Issue", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.issue", ftypes.STRING, nil, nil, nil, "S = Initial Settlement R = Re-issued Settlement")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_count = ProtoField.new("Leg Count", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.legcount", ftypes.UINT8, nil, nil, nil, "The number of legs in the complex instrument")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_group = ProtoField.new("Leg Group", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.leggroup", ftypes.STRING, nil, nil, nil, "Leg")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.legratio", ftypes.INT32)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.legsymbol", ftypes.STRING, nil, nil, nil, "Option, Future or Equity Symbol of leg")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.length = ProtoField.new("Length", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.listing_state = ProtoField.new("Listing State", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.listingstate", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.low_price = ProtoField.new("Low Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.lowprice", ftypes.DOUBLE, nil, nil, nil, "Lowest trade price or best offer for the day.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.low_price_1 = ProtoField.new("Low Price 1", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.lowprice1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set if Low Price is valid")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.market_mechanism = ProtoField.new("Market Mechanism", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.marketmechanism", ftypes.STRING, nil, nil, nil, "MMT Level level 1")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_count = ProtoField.new("Message Count", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_length = ProtoField.new("Message Length", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_type = ProtoField.new("Message Type", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modification_indicator = ProtoField.new("Modification Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.modificationindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.4")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.multiplier = ProtoField.new("Multiplier", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.multiplier", ftypes.DOUBLE, nil, nil, nil, "Width Multiplier")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.negotiated_trade = ProtoField.new("Negotiated Trade", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.negotiatedtrade", ftypes.STRING, nil, nil, nil, "MMT Levels 3.2")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.off_book_automated_indicator = ProtoField.new("Off Book Automated Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.offbookautomatedindicator", ftypes.STRING, nil, nil, nil, "MMT Level 3.7")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_and_close_price = ProtoField.new("Open And Close Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.openandcloseprice", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Set if both Open and Close Price fields contain valid values")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_interest = ProtoField.new("Open Interest", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.openinterest", ftypes.UINT32, nil, nil, nil, "Unused in CEDX")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_price = ProtoField.new("Open Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.openprice", ftypes.DOUBLE, nil, nil, nil, "If Total Volume greater than 0, represents the first trade of the day")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.opening_condition = ProtoField.new("Opening Condition", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.openingcondition", ftypes.STRING, nil, nil, nil, "O = Would open Q = Need quote to open B = Need more buyers S = Need more sellers C = Crossed Composite Market")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_id = ProtoField.new("Order Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.participant_id = ProtoField.new("Participant Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.participantid", ftypes.STRING, nil, nil, nil, "Executing Broker (optional) of firm attributed to this quote")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price = ProtoField.new("Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.price", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_formation_discovery_process = ProtoField.new("Price Formation Discovery Process", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.priceformationdiscoveryprocess", ftypes.STRING, nil, nil, nil, "MMT Level 3.8")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_increment = ProtoField.new("Price Increment", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.priceincrement", ftypes.DOUBLE, nil, nil, nil, "Minimum Price Increment")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level = ProtoField.new("Price Level", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.pricelevel", ftypes.DOUBLE)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_count = ProtoField.new("Price Level Count", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.pricelevelcount", ftypes.UINT8, nil, nil, nil, "Number of price levels present in this auction")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_group = ProtoField.new("Price Level Group", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.pricelevelgroup", ftypes.STRING, nil, nil, nil, "Price Level")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_short = ProtoField.new("Price Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.priceshort", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.product_code_long = ProtoField.new("Product Code Long", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.productcodelong", ftypes.STRING, nil, nil, nil, "Cboe Symbol for underlying Product")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.product_code_short = ProtoField.new("Product Code Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.productcodeshort", ftypes.STRING, nil, nil, nil, "Product")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.publication_mode_deferral_reason = ProtoField.new("Publication Mode Deferral Reason", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.publicationmodedeferralreason", ftypes.STRING, nil, nil, nil, "MMT Level 4.1")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.quantity = ProtoField.new("Quantity", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.quantity", ftypes.UINT32, nil, nil, nil, "Instrument quantity added to the complex book (may be less than the number entered).")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.quantity_short = ProtoField.new("Quantity Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.quantityshort", ftypes.UINT16, nil, nil, nil, "Instrument quantity being added to the complex book (may be less than the number entered).")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reference_price = ProtoField.new("Reference Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.referenceprice", ftypes.DOUBLE, nil, nil, nil, "Collared VMIM price")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.remaining_quantity = ProtoField.new("Remaining Quantity", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.remainingquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts remaining after the execution")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.second_unused_1 = ProtoField.new("Second Unused 1", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.secondunused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Reserved")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.sell_contracts = ProtoField.new("Sell Contracts", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.sellcontracts", ftypes.UINT32, nil, nil, nil, "Cumulative sell contracts at the Reference Price and below")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.sequence = ProtoField.new("Sequence", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.settlement_price = ProtoField.new("Settlement Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.settlementprice", ftypes.DOUBLE)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.side = ProtoField.new("Side", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.side", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.sideindicator", ftypes.STRING, nil, nil, nil, "Order Side")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.special_dividend = ProtoField.new("Special Dividend", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.specialdividend", ftypes.STRING, nil, nil, nil, "MMT Level 3.6")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.status = ProtoField.new("Status", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.status", ftypes.STRING, nil, nil, nil, "Trading Status")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.strike_price = ProtoField.new("Strike Price", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.strikeprice", ftypes.DOUBLE, nil, nil, nil, "Strike Price of Instrument")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.summary_flags = ProtoField.new("Summary Flags", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.summaryflags", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol = ProtoField.new("Symbol", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.symbol", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol_long = ProtoField.new("Symbol Long", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.symbollong", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol_short = ProtoField.new("Symbol Short", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.symbolshort", ftypes.STRING, nil, nil, nil, "Symbol")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time = ProtoField.new("Time", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.time", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Eastern Time")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time_offset = ProtoField.new("Time Offset", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.total_volume = ProtoField.new("Total Volume", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_date = ProtoField.new("Trade Date", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradedate", ftypes.UINT32, nil, nil, nil, "Trade Date for the settlement")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_flags = ProtoField.new("Trade Flags", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradeflags", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_id = ProtoField.new("Trade Id", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradeid", ftypes.UINT64, nil, nil, nil, "Cboe generated identifier of this trade. This identifier is guaranteed to be unique for at least 7 calendar days.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_timestamp_utc = ProtoField.new("Trade Timestamp", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradetimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_timestamp = ProtoField.new("Trade Timestamp", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradetimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Date/Time on which the trade occurred, encoded as the number of nanoseconds since the January 1st 1970 UTC (also known as the Unix epoch).")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trading_mode = ProtoField.new("Trading Mode", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradingmode", ftypes.STRING, nil, nil, nil, "MMT Level level 2")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_category = ProtoField.new("Transaction Category", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.transactioncategory", ftypes.STRING, nil, nil, nil, "MMT Levels 3.1")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unit = ProtoField.new("Unit", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unused_1 = ProtoField.new("Unused 1", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.unused1", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Reserved")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unused_3 = ProtoField.new("Unused 3", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.unused3", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved 5-7 Bits")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.volume = ProtoField.new("Volume", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.volume", ftypes.UINT32, nil, nil, nil, "Total volume of responses at this Price Level")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.width_type = ProtoField.new("Width Type", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.widthtype", ftypes.STRING, nil, nil, nil, "R = Regular")

-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Framing
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message = ProtoField.new("Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.message", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_header = ProtoField.new("Message Header", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messageheader", ftypes.STRING)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.packet = ProtoField.new("Packet", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.packet_header = ProtoField.new("Packet Header", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.packetheader", ftypes.STRING)

-- Cboe CedxDerivatives MulticastDepthOfBook 1.11 Application Messages
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_cancel_message = ProtoField.new("Auction Cancel Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctioncancelmessage", ftypes.STRING, nil, nil, nil, "Auction Cancel messages are used to disseminate the cancellation of an earlier Auction Notification message as a result of a user cancellation of the original order, a user modification request to change the price or increase the original order quantity, or a fading of the NBBO")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_liquidity_message = ProtoField.new("Auction Liquidity Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionliquiditymessage", ftypes.STRING, nil, nil, nil, "An Auction Liquidity Message is sent out for all AIM Auctions to give an indication of the level of response to a given Auction")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_notification_message = ProtoField.new("Auction Notification Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionnotificationmessage", ftypes.STRING, nil, nil, nil, "Auction Notification messages are used to disseminate order details of an auction")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_summary_message = ProtoField.new("Auction Summary Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionsummarymessage", ftypes.STRING, nil, nil, nil, "Auction Summary messages are used to disseminate the results of an auction in a Cboe auction eligible security")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_trade_message = ProtoField.new("Auction Trade Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctiontrademessage", ftypes.STRING, nil, nil, nil, "Auction Trade messages are used to disseminate executions resulting from an options auction")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.complex_instrument_definition_message = ProtoField.new("Complex Instrument Definition Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.complexinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "A Complex Instrument Definition message represents a complex instrument that is available to place orders")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever an open order is completely canceled. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.end_of_day_summary_message = ProtoField.new("End Of Day Summary Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.endofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The End of Day Summary is sent out right after trading ends for a symbol and contains a summary of trading activity for that symbol for the day")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.end_of_session = ProtoField.new("End Of Session", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.endofsession", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.fast_status_message = ProtoField.new("Fast Status Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.faststatusmessage", ftypes.STRING, nil, nil, nil, "The Fast Status Message is used to indicate that Cboe Europe now consider the given product to be in a Fast Market")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.futures_instrument_definition_message = ProtoField.new("Futures Instrument Definition Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.futuresinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "Futures Instrument Definition")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.opening_auction_update_message = ProtoField.new("Opening Auction Update Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.openingauctionupdatemessage", ftypes.STRING, nil, nil, nil, "Opening Auction Update messages are used to disseminate price and size information during the Opening and Re-Opening (halt) auctions")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.options_instrument_definition_message = ProtoField.new("Options Instrument Definition Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.optionsinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "Options Instrument Definition")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_executed_at_price_size_message = ProtoField.new("Order Executed At Price Size Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.orderexecutedatpricesizemessage", ftypes.STRING, nil, nil, nil, "Order Executed at Price/Size messages are sent when a visible order on the Cboe book is executed in whole or in part at a different price than the limit price on the original Add Order message or the limit order price in the latest Modify Order message referencing the Order Id.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cboe book is executed in whole or in part")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.settlement_message = ProtoField.new("Settlement Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.settlementmessage", ftypes.STRING, nil, nil, nil, "Settlement messages are normally sent once per day per instrument after settlement prices have been calculated for all applicable instruments on a given business date")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time_message = ProtoField.new("Time Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is immediately generated and sent when there is a PITCH event for a given clock second")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution is broken")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_extended_message = ProtoField.new("Trade Extended Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradeextendedmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of complex order auctions on the Cboe complex book.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a complex instrument.")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_begin_message = ProtoField.new("Transaction Begin Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.transactionbeginmessage", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_end_message = ProtoField.new("Transaction End Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.transactionendmessage", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.width_update_message = ProtoField.new("Width Update Message", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.widthupdatemessage", ftypes.STRING, nil, nil, nil, "The Width Update message is used to communicate the opening quote width multiplier")

-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Generated Fields
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_group_index = ProtoField.new("Leg Group Index", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.leggroupindex", ftypes.UINT16)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_index = ProtoField.new("Message Index", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messageindex", ftypes.UINT16)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_group_index = ProtoField.new("Price Level Group Index", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.pricelevelgroupindex", ftypes.UINT16)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.messagesequencenumber", ftypes.UINT64)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_end_time = ProtoField.new("Auction End Time", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.auctionendtime", ftypes.UINT64)
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.timestamp = ProtoField.new("Timestamp", "cboe.cedxderivatives.multicastdepthofbook.pitch.v1.11.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Element Dissection Options
show.application_messages = true
show.structs = true
show.repeating_groups = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Show Options
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_application_messages then
    show.application_messages = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_headers then
    show.headers = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_headers
  end
  if show.padding ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_padding then
    show.padding = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_structs then
    show.structs = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_indexes then
    show.indexes = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_sequences then
    show.sequences = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.show_sequences
  end
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format ~= omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.timestamp_format then
    cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.prefs.timestamp_format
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
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation = {}
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.data = function(packet)
  local key = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.key(packet)
  local data = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.flows[key]
  if data == nil then
    data = { time = { last = nil, frames = {} } }
    cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.current = nil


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
-- Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Algorithmic Indicator: MMT Level 3.9

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator = {}

-- Size: Algorithmic Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.size = 1

-- Parse: Algorithmic Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.parse = TvbRange.string

-- Display: Algorithmic Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.display = function(value)
  return "Algorithmic Indicator: "..value
end

-- Dissect: Algorithmic Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.algorithmic_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Algorithmic Trade: MMT Level 3.9

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade = {}

-- Size: Algorithmic Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.size = 1

-- Parse: Algorithmic Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.parse = TvbRange.string

-- Display: Algorithmic Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.labels = {
  ["H"] = "Algorithmic Trade: Algorithmic Trade (H)",
  ["-"] = "Algorithmic Trade: Non Algorithmic Trade (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.labels[value] or "Algorithmic Trade: Unknown("..value..")"
end

-- Dissect: Algorithmic Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.algorithmic_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Offset: Nanosecond offset from last timestamp

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset = {}

-- Size: Auction End Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.size = 4

-- Parse: Auction End Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.parse = TvbRange.le_uint

-- Display: Auction End Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.display = function(value)
  return "Auction End Offset: "..value
end

-- Dissect: Auction End Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_end_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Day specific identifier assigned to this auction

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id = {}

-- Size: Auction Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size = 8

-- Parse: Auction Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.parse = TvbRange.le_uint64

-- Display: Auction Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Only Price: Uncollared VMIM price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price = {}

-- Size: Auction Only Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.size = 8

-- Parse: Auction Only Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.parse = TvbRange.le_int64

-- Display: Auction Only Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.display = function(value)
  return "Auction Only Price: "..value
end

-- Translate: Auction Only Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Auction Only Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_only_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Opening Type

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type = {}

-- Size: Auction Opening Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.size = 1

-- Parse: Auction Opening Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.parse = TvbRange.string

-- Display: Auction Opening Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.display = function(value)
  return "Auction Opening Type: "..value
end

-- Dissect: Auction Opening Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_opening_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: O = Regular Opening

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type = {}

-- Size: Auction Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.size = 1

-- Parse: Auction Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.parse = TvbRange.string

-- Display: Auction Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.labels = {
  ["O"] = "Auction Type: Opening Auction (O)",
  ["B"] = "Auction Type: Aim (B)",
  ["C"] = "Auction Type: C Rfq (C)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Benchmark Reference Price Indicator: MMT Levels 3.5

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator = {}

-- Size: Benchmark Reference Price Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.size = 1

-- Parse: Benchmark Reference Price Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.parse = TvbRange.string

-- Display: Benchmark Reference Price Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.labels = {
  ["B"] = "Benchmark Reference Price Indicator: Benchmark Trade If Optionally Set By Reporting Party (B)",
  ["S"] = "Benchmark Reference Price Indicator: Reference Price Trade (S)",
  ["-"] = "Benchmark Reference Price Indicator: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.labels[value] or "Benchmark Reference Price Indicator: Unknown("..value..")"
end

-- Dissect: Benchmark Reference Price Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.benchmark_reference_price_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Volume: Total number of block contracts traded

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume = {}

-- Size: Block Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.size = 4

-- Parse: Block Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.parse = TvbRange.le_uint

-- Display: Block Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.display = function(value)
  return "Block Volume: "..value
end

-- Dissect: Block Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.block_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Contracts: Cumulative buy contracts at the Reference Price and above

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts = {}

-- Size: Buy Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.size = 4

-- Parse: Buy Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.parse = TvbRange.le_uint

-- Display: Buy Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.display = function(value)
  return "Buy Contracts: "..value
end

-- Dissect: Buy Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.buy_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Call Put: Call/Put

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put = {}

-- Size: Call Put
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.size = 1

-- Parse: Call Put
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.parse = TvbRange.string

-- Display: Call Put
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.labels = {
  ["P"] = "Call Put: Put (P)",
  ["C"] = "Call Put: Call (C)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.labels[value] or "Call Put: Unknown("..value..")"
end

-- Dissect: Call Put
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.call_put, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Contracts Long: Number of contracts cancelled

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long = {}

-- Size: Cancelled Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.size = 4

-- Parse: Cancelled Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.parse = TvbRange.le_uint

-- Display: Cancelled Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.display = function(value)
  return "Cancelled Contracts Long: "..value
end

-- Dissect: Cancelled Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cancelled_contracts_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Contracts Short: Number of contracts cancelled

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short = {}

-- Size: Cancelled Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.size = 2

-- Parse: Cancelled Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.parse = TvbRange.le_uint

-- Display: Cancelled Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.display = function(value)
  return "Cancelled Contracts Short: "..value
end

-- Dissect: Cancelled Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cancelled_contracts_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cboe Trade Flags

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags = {}

-- Size: Cboe Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.size = 1

-- Parse: Cboe Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.parse = TvbRange.string

-- Display: Cboe Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.labels = {
  ["4"] = "Cboe Trade Flags: Eu The Trade Was Reported To Cboe On Time And In The Main Session (4)",
  ["5"] = "Cboe Trade Flags: Eu The Trade Was Reported To Cboe Late (5)",
  ["6"] = "Cboe Trade Flags: Eu The Trade Was Reported To Cboe Out Of The Main Session (6)",
  ["7"] = "Cboe Trade Flags: Eu The Trade Was Reported To Cboe Late And Out Of The Main Session (7)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.labels[value] or "Cboe Trade Flags: Unknown("..value..")"
end

-- Dissect: Cboe Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.cboe_trade_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Price: For futures represents a calculated price based upon VWAP, last traded or mid-point
-- price. For options represents a price provided by an external vendor

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price = {}

-- Size: Close Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.size = 8

-- Parse: Close Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.parse = TvbRange.le_uint64

-- Display: Close Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.display = function(value)
  return "Close Price: "..value
end

-- Translate: Close Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Close Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Complex Instrument Id

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id = {}

-- Size: Complex Instrument Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.size = 6

-- Display: Complex Instrument Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.display = function(value)
  return "Complex Instrument Id: "..value
end

-- Dissect: Complex Instrument Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.complex_instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Bid Price: Bid Price of the prevailing Composite Market

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price = {}

-- Size: Composite Market Bid Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.size = 8

-- Parse: Composite Market Bid Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.parse = TvbRange.le_int64

-- Display: Composite Market Bid Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.display = function(value)
  return "Composite Market Bid Price: "..value
end

-- Translate: Composite Market Bid Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Bid Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.composite_market_bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Composite Market Offer Price: Offer Price of the prevailing Composite Market

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price = {}

-- Size: Composite Market Offer Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.size = 8

-- Parse: Composite Market Offer Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.parse = TvbRange.le_int64

-- Display: Composite Market Offer Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.display = function(value)
  return "Composite Market Offer Price: "..value
end

-- Translate: Composite Market Offer Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Composite Market Offer Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.composite_market_offer_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: Contract size of Instrument

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size = {}

-- Size: Contract Size
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.size = 2

-- Parse: Contract Size
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.parse = TvbRange.le_uint

-- Display: Contract Size
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts Extended: Number of contracts executed

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended = {}

-- Size: Contracts Extended
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.size = 8

-- Parse: Contracts Extended
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.parse = TvbRange.le_uint64

-- Display: Contracts Extended
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.display = function(value)
  return "Contracts Extended: "..value
end

-- Dissect: Contracts Extended
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_extended, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts Long: Number of contracts associated with this order after this modify

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long = {}

-- Size: Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size = 4

-- Parse: Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.parse = TvbRange.le_uint

-- Display: Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.display = function(value)
  return "Contracts Long: "..value
end

-- Dissect: Contracts Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contracts Short: Number of contracts associated with this order after this modify

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short = {}

-- Size: Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.size = 2

-- Parse: Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.parse = TvbRange.le_uint

-- Display: Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.display = function(value)
  return "Contracts Short: "..value
end

-- Dissect: Contracts Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.contracts_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Crossing Trade: MMT Level 3.3

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade = {}

-- Size: Crossing Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.size = 1

-- Parse: Crossing Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.parse = TvbRange.string

-- Display: Crossing Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.labels = {
  ["X"] = "Crossing Trade: Crossing Trade (X)",
  ["-"] = "Crossing Trade: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.labels[value] or "Crossing Trade: Unknown("..value..")"
end

-- Dissect: Crossing Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.crossing_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Currency: Traded currency.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency = {}

-- Size: Currency
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.size = 3

-- Display: Currency
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.display = function(value)
  return "Currency: "..value
end

-- Dissect: Currency
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Indicator

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator = {}

-- Size: Customer Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.size = 1

-- Parse: Customer Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.parse = TvbRange.string

-- Display: Customer Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.labels = {
  ["N"] = "Customer Indicator: Non Customer (N)",
  ["C"] = "Customer Indicator: Customer (C)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.labels[value] or "Customer Indicator: Unknown("..value..")"
end

-- Dissect: Customer Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.customer_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Deferral Or Enrichment Type: MMT Level 4.2

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type = {}

-- Size: Deferral Or Enrichment Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.size = 1

-- Parse: Deferral Or Enrichment Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.parse = TvbRange.string

-- Display: Deferral Or Enrichment Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.labels = {
  ["1"] = "Deferral Or Enrichment Type: Limited Details Trade (1)",
  ["2"] = "Deferral Or Enrichment Type: Daily Aggregated Trade (2)",
  ["3"] = "Deferral Or Enrichment Type: Volume Omission Trade (3)",
  ["4"] = "Deferral Or Enrichment Type: Four Weeks Aggregation Trade (4)",
  ["5"] = "Deferral Or Enrichment Type: Indefinite Aggregation Trade (5)",
  ["6"] = "Deferral Or Enrichment Type: Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form (6)",
  ["7"] = "Deferral Or Enrichment Type: Full Details Of Earlier Limited Details Trade (7)",
  ["8"] = "Deferral Or Enrichment Type: Full Details Of Earlier Daily Aggregated Trade (8)",
  ["9"] = "Deferral Or Enrichment Type: Full Details Of Earlier Volume Omission Trade (9)",
  ["V"] = "Deferral Or Enrichment Type: Full Details Of Four Weeks Aggregation Trade (V)",
  ["W"] = "Deferral Or Enrichment Type: Full Details Of Earlier Volume Omission Trade Eligible For Subsequent Enrichment In Aggregated Form (W)",
  ["-"] = "Deferral Or Enrichment Type: Not Applicable (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.labels[value] or "Deferral Or Enrichment Type: Unknown("..value..")"
end

-- Dissect: Deferral Or Enrichment Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.deferral_or_enrichment_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Duplicative Indicator: MMT Level 5

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator = {}

-- Size: Duplicative Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.size = 1

-- Parse: Duplicative Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.parse = TvbRange.string

-- Display: Duplicative Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.labels = {
  ["1"] = "Duplicative Indicator: Duplicative Trade Report (1)",
  ["-"] = "Duplicative Indicator: Unique Trade Report (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.labels[value] or "Duplicative Indicator: Unknown("..value..")"
end

-- Dissect: Duplicative Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.duplicative_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ecrp Volume: Unused in CEDX

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume = {}

-- Size: Ecrp Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.size = 4

-- Parse: Ecrp Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.parse = TvbRange.le_uint

-- Display: Ecrp Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.display = function(value)
  return "Ecrp Volume: "..value
end

-- Dissect: Ecrp Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.ecrp_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ex Cum Dividend: MMT Level 3.6

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend = {}

-- Size: Ex Cum Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.size = 1

-- Parse: Ex Cum Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.parse = TvbRange.string

-- Display: Ex Cum Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.labels = {
  ["E"] = "Ex Cum Dividend: Ex Cum Special Dividend If Optionally Set By Reporting Party (E)",
  ["-"] = "Ex Cum Dividend: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.labels[value] or "Ex Cum Dividend: Unknown("..value..")"
end

-- Dissect: Ex Cum Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.ex_cum_dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares/contracts executed

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity = {}

-- Size: Executed Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id = {}

-- Size: Execution Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size = 8

-- Parse: Execution Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Venue: Always CEDX.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue = {}

-- Size: Execution Venue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.size = 4

-- Display: Execution Venue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.display = function(value)
  return "Execution Venue: "..value
end

-- Dissect: Execution Venue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_venue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration Date of Instrument

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date = {}

-- Size: Expiration Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.size = 4

-- Parse: Expiration Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.parse = TvbRange.le_uint

-- Display: Expiration Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: Highest trade price or best bid for the day.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price = {}

-- Size: High Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.size = 8

-- Parse: High Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.parse = TvbRange.le_uint64

-- Display: High Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: High Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Indicative Price: Equal to Reference Price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price = {}

-- Size: Indicative Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.size = 8

-- Parse: Indicative Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.parse = TvbRange.le_int64

-- Display: Indicative Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.display = function(value)
  return "Indicative Price: "..value
end

-- Translate: Indicative Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Indicative Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.indicative_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Is Fast: LPP obligations

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast = {}

-- Size: Is Fast
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.size = 1

-- Parse: Is Fast
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.parse = TvbRange.uint

-- Display: Is Fast
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.labels = {
  [0] = "Is Fast: Normal (0)",
  [1] = "Is Fast: Fast (1)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.labels[value] or "Is Fast: Unknown("..value..")"
end

-- Dissect: Is Fast
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.is_fast, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue: S = Initial Settlement R = Re-issued Settlement

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue = {}

-- Size: Issue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.size = 1

-- Parse: Issue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.parse = TvbRange.string

-- Display: Issue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.labels = {
  ["S"] = "Issue: Initial Settlement (S)",
  ["R"] = "Issue: Reissued Settlement (R)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.labels[value] or "Issue: Unknown("..value..")"
end

-- Dissect: Issue
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.issue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Count: The number of legs in the complex instrument

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count = {}

-- Size: Leg Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.size = 1

-- Parse: Leg Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio = {}

-- Size: Leg Ratio
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: Option, Future or Equity Symbol of leg

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol = {}

-- Size: Leg Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.size = 6

-- Display: Leg Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length = {}

-- Size: Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.size = 2

-- Parse: Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing State

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state = {}

-- Size: Listing State
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.size = 1

-- Parse: Listing State
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.parse = TvbRange.string

-- Display: Listing State
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.labels = {
  ["A"] = "Listing State: Active (A)",
  ["I"] = "Listing State: Inactive (I)",
  ["T"] = "Listing State: Test (T)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.labels[value] or "Listing State: Unknown("..value..")"
end

-- Dissect: Listing State
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.listing_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: Lowest trade price or best offer for the day.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price = {}

-- Size: Low Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.size = 8

-- Parse: Low Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.parse = TvbRange.le_uint64

-- Display: Low Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Low Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Mechanism: MMT Level level 1

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism = {}

-- Size: Market Mechanism
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.size = 1

-- Parse: Market Mechanism
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.parse = TvbRange.string

-- Display: Market Mechanism
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.labels = {
  ["1"] = "Market Mechanism: Central Limit Order Book (1)",
  ["2"] = "Market Mechanism: Quote Driven Market (2)",
  ["3"] = "Market Mechanism: Dark Order Book (3)",
  ["4"] = "Market Mechanism: Off Book (4)",
  ["5"] = "Market Mechanism: Periodic Auction (5)",
  ["6"] = "Market Mechanism: Request For Quotes (6)",
  ["7"] = "Market Mechanism: Any Other Including Hybrid (7)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.labels[value] or "Market Mechanism: Unknown("..value..")"
end

-- Dissect: Market Mechanism
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.market_mechanism, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count = {}

-- Size: Message Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.size = 1

-- Parse: Message Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length = {}

-- Size: Message Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.size = 1

-- Parse: Message Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type = {}

-- Size: Message Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.size = 1

-- Parse: Message Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.display = function(value)
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0x40 then
    return "Message Type: Add Order Long Message (0x40)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
  end
  if value == 0x24 then
    return "Message Type: Order Executed At Price Size Message (0x24)"
  end
  if value == 0x25 then
    return "Message Type: Reduce Size Long Message (0x25)"
  end
  if value == 0x26 then
    return "Message Type: Reduce Size Short Message (0x26)"
  end
  if value == 0x27 then
    return "Message Type: Modify Order Long Message (0x27)"
  end
  if value == 0x28 then
    return "Message Type: Modify Order Short Message (0x28)"
  end
  if value == 0x29 then
    return "Message Type: Delete Order Message (0x29)"
  end
  if value == 0x41 then
    return "Message Type: Trade Long Message (0x41)"
  end
  if value == 0x2B then
    return "Message Type: Trade Short Message (0x2B)"
  end
  if value == 0x32 then
    return "Message Type: Trade Extended Message (0x32)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session (0x2D)"
  end
  if value == 0xBC then
    return "Message Type: Transaction Begin Message (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End Message (0xBD)"
  end
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0xE2 then
    return "Message Type: Fast Status Message (0xE2)"
  end
  if value == 0x96 then
    return "Message Type: Auction Summary Message (0x96)"
  end
  if value == 0xD1 then
    return "Message Type: Opening Auction Update Message (0xD1)"
  end
  if value == 0xAD then
    return "Message Type: Auction Notification Message (0xAD)"
  end
  if value == 0xAE then
    return "Message Type: Auction Cancel Message (0xAE)"
  end
  if value == 0xDF then
    return "Message Type: Auction Trade Message (0xDF)"
  end
  if value == 0xDE then
    return "Message Type: Auction Liquidity Message (0xDE)"
  end
  if value == 0xD2 then
    return "Message Type: Width Update Message (0xD2)"
  end
  if value == 0xDA then
    return "Message Type: Futures Instrument Definition Message (0xDA)"
  end
  if value == 0xDB then
    return "Message Type: Options Instrument Definition Message (0xDB)"
  end
  if value == 0xDC then
    return "Message Type: Complex Instrument Definition Message (0xDC)"
  end
  if value == 0x2C then
    return "Message Type: Trade Break Message (0x2C)"
  end
  if value == 0xB9 then
    return "Message Type: Settlement Message (0xB9)"
  end
  if value == 0xBA then
    return "Message Type: End Of Day Summary Message (0xBA)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Modification Indicator: MMT Level 3.4

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator = {}

-- Size: Modification Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.size = 1

-- Parse: Modification Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.parse = TvbRange.string

-- Display: Modification Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.labels = {
  ["A"] = "Modification Indicator: Indicates A Modification Of A Previously Reported Trade (A)",
  ["C"] = "Modification Indicator: Indicates A Cancellation Of A Previously Reported Trade (C)",
  ["-"] = "Modification Indicator: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.labels[value] or "Modification Indicator: Unknown("..value..")"
end

-- Dissect: Modification Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modification_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Multiplier: Width Multiplier

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier = {}

-- Size: Multiplier
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.size = 4

-- Parse: Multiplier
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.parse = TvbRange.le_uint

-- Display: Multiplier
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.display = function(value)
  return "Multiplier: "..value
end

-- Translate: Multiplier
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.translate = function(raw)
  return raw/10
end

-- Dissect: Multiplier
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.multiplier, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Negotiated Trade: MMT Levels 3.2

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade = {}

-- Size: Negotiated Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.size = 1

-- Parse: Negotiated Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.parse = TvbRange.string

-- Display: Negotiated Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.labels = {
  ["1"] = "Negotiated Trade: Negotiated Trade In Liquid Financial Instruments (1)",
  ["2"] = "Negotiated Trade: Negotiated Trade In Illiquid Financial Instruments (2)",
  ["3"] = "Negotiated Trade: Negotiated Trade Subject To Conditions Other Than The Current Market Price (3)",
  ["N"] = "Negotiated Trade: Negotiated Trade Where None Of The Above Apply (N)",
  ["4"] = "Negotiated Trade: Pre Trade Transparency Waiver For Illiquid Instrument On An Si (4)",
  ["5"] = "Negotiated Trade: Pre Trade Transparency Waiver For Above Standard Market Size On An Si (5)",
  ["6"] = "Negotiated Trade: Pre Trade Transparency Waivers For Illiquid Instrument On An Si And Above Standard Market Size On An Si (6)",
  ["-"] = "Negotiated Trade: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.labels[value] or "Negotiated Trade: Unknown("..value..")"
end

-- Dissect: Negotiated Trade
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.negotiated_trade, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Off Book Automated Indicator: MMT Level 3.7

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator = {}

-- Size: Off Book Automated Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.size = 1

-- Parse: Off Book Automated Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.parse = TvbRange.string

-- Display: Off Book Automated Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.labels = {
  ["Q"] = "Off Book Automated Indicator: Automated (Q)",
  ["M"] = "Off Book Automated Indicator: Manual (M)",
  ["-"] = "Off Book Automated Indicator: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.labels[value] or "Off Book Automated Indicator: Unknown("..value..")"
end

-- Dissect: Off Book Automated Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.off_book_automated_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Unused in CEDX

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest = {}

-- Size: Open Interest
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.size = 4

-- Parse: Open Interest
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.parse = TvbRange.le_uint

-- Display: Open Interest
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: If Total Volume greater than 0, represents the first trade of the day

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price = {}

-- Size: Open Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.size = 8

-- Parse: Open Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.parse = TvbRange.le_uint64

-- Display: Open Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Open Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Opening Condition: O = Would open Q = Need quote to open B = Need more buyers S = Need more
-- sellers C = Crossed Composite Market

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition = {}

-- Size: Opening Condition
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.size = 1

-- Parse: Opening Condition
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.parse = TvbRange.string

-- Display: Opening Condition
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.labels = {
  ["O"] = "Opening Condition: Would Open (O)",
  ["Q"] = "Opening Condition: Need Quote To Open (Q)",
  ["B"] = "Opening Condition: Need More Buyers (B)",
  ["S"] = "Opening Condition: Need More Sellers (S)",
  ["C"] = "Opening Condition: Crossed Composite Market (C)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.labels[value] or "Opening Condition: Unknown("..value..")"
end

-- Dissect: Opening Condition
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.opening_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id = {}

-- Size: Order Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size = 8

-- Parse: Order Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Executing Broker (optional) of firm attributed to this quote

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id = {}

-- Size: Participant Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.size = 4

-- Display: Participant Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The limit order price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price = {}

-- Size: Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size = 8

-- Parse: Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.parse = TvbRange.le_int64

-- Display: Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Formation Discovery Process: MMT Level 3.8

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process = {}

-- Size: Price Formation Discovery Process
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.size = 1

-- Parse: Price Formation Discovery Process
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.parse = TvbRange.string

-- Display: Price Formation Discovery Process
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.labels = {
  ["P"] = "Price Formation Discovery Process: Standard Trade For The Specified Market Mechanism Or Trading Mode (P)",
  ["T"] = "Price Formation Discovery Process: Non Price Forming Trade (T)",
  ["J"] = "Price Formation Discovery Process: Trade Not Contributing To Price Discovery Process (J)",
  ["N"] = "Price Formation Discovery Process: Price Is Currently Not Available But Pending (N)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.labels[value] or "Price Formation Discovery Process: Unknown("..value..")"
end

-- Dissect: Price Formation Discovery Process
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_formation_discovery_process, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Increment: Minimum Price Increment

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment = {}

-- Size: Price Increment
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.size = 8

-- Parse: Price Increment
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.parse = TvbRange.le_int64

-- Display: Price Increment
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.display = function(value)
  return "Price Increment: "..value
end

-- Translate: Price Increment
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Increment
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Level

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level = {}

-- Size: Price Level
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.size = 8

-- Parse: Price Level
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.parse = TvbRange.le_int64

-- Display: Price Level
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.display = function(value)
  return "Price Level: "..value
end

-- Translate: Price Level
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Level
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Level Count: Number of price levels present in this auction

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count = {}

-- Size: Price Level Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.size = 1

-- Parse: Price Level Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.parse = TvbRange.uint

-- Display: Price Level Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.display = function(value)
  return "Price Level Count: "..value
end

-- Dissect: Price Level Count
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: The limit order price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short = {}

-- Size: Price Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.size = 2

-- Parse: Price Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.parse = TvbRange.le_int

-- Display: Price Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code Long: Cboe Symbol for underlying Product

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long = {}

-- Size: Product Code Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.size = 8

-- Display: Product Code Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.display = function(value)
  return "Product Code Long: "..value
end

-- Dissect: Product Code Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.product_code_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Product Code Short: Product

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short = {}

-- Size: Product Code Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.size = 6

-- Display: Product Code Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.display = function(value)
  return "Product Code Short: "..value
end

-- Dissect: Product Code Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.product_code_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Publication Mode Deferral Reason: MMT Level 4.1

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason = {}

-- Size: Publication Mode Deferral Reason
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.size = 1

-- Parse: Publication Mode Deferral Reason
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.parse = TvbRange.string

-- Display: Publication Mode Deferral Reason
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.labels = {
  ["1"] = "Publication Mode Deferral Reason: Trade Report Reported Late Without Permitted Deferral (1)",
  ["2"] = "Publication Mode Deferral Reason: Deferral Trade For Large In Scale (2)",
  ["3"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument (3)",
  ["4"] = "Publication Mode Deferral Reason: Deferral Trade For Size Specific (4)",
  ["5"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument And Size Specific (5)",
  ["6"] = "Publication Mode Deferral Reason: Deferral Trade For Illiquid Instrument And Large In Scale (6)",
  ["-"] = "Publication Mode Deferral Reason: Not Specified (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.labels[value] or "Publication Mode Deferral Reason: Unknown("..value..")"
end

-- Dissect: Publication Mode Deferral Reason
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.publication_mode_deferral_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: Instrument quantity added to the complex book (may be less than the number entered).

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity = {}

-- Size: Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.size = 4

-- Parse: Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.parse = TvbRange.le_uint

-- Display: Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity Short: Instrument quantity being added to the complex book (may be less than the number
-- entered).

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short = {}

-- Size: Quantity Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.size = 2

-- Parse: Quantity Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.parse = TvbRange.le_uint

-- Display: Quantity Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.display = function(value)
  return "Quantity Short: "..value
end

-- Dissect: Quantity Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.quantity_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Price: Collared VMIM price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price = {}

-- Size: Reference Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.size = 8

-- Parse: Reference Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.parse = TvbRange.le_int64

-- Display: Reference Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.display = function(value)
  return "Reference Price: "..value
end

-- Translate: Reference Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Reference Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reference_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Remaining Quantity: Number of shares/contracts remaining after the execution

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity = {}

-- Size: Remaining Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.size = 4

-- Parse: Remaining Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.parse = TvbRange.le_uint

-- Display: Remaining Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.display = function(value)
  return "Remaining Quantity: "..value
end

-- Dissect: Remaining Quantity
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.remaining_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3 = {}

-- Size: Reserved 3
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.size = 3

-- Parse: Reserved 3
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sell Contracts: Cumulative sell contracts at the Reference Price and below

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts = {}

-- Size: Sell Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.size = 4

-- Parse: Sell Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.parse = TvbRange.le_uint

-- Display: Sell Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.display = function(value)
  return "Sell Contracts: "..value
end

-- Dissect: Sell Contracts
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.sell_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence = {}

-- Size: Sequence
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.size = 4

-- Parse: Sequence
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price = {}

-- Size: Settlement Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.size = 8

-- Parse: Settlement Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.parse = TvbRange.le_uint64

-- Display: Settlement Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Settlement Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side = {}

-- Size: Side
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.size = 1

-- Parse: Side
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.parse = TvbRange.string

-- Display: Side
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.display = function(value)
  return "Side: "..value
end

-- Dissect: Side
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: Order Side

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator = {}

-- Size: Side Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Special Dividend: MMT Level 3.6

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend = {}

-- Size: Special Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.size = 1

-- Parse: Special Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.parse = TvbRange.string

-- Display: Special Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.display = function(value)
  return "Special Dividend: "..value
end

-- Dissect: Special Dividend
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.special_dividend, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Status: Trading Status

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status = {}

-- Size: Status
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.size = 1

-- Parse: Status
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.parse = TvbRange.string

-- Display: Status
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.labels = {
  ["C"] = "Status: Closed (C)",
  ["Q"] = "Status: Queuing (Q)",
  ["O"] = "Status: Opening Auction (O)",
  ["T"] = "Status: Trading (T)",
  ["S"] = "Status: Suspension (S)",
  ["H"] = "Status: Halted (H)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.labels[value] or "Status: Unknown("..value..")"
end

-- Dissect: Status
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Strike Price: Strike Price of Instrument

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price = {}

-- Size: Strike Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.size = 8

-- Parse: Strike Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.parse = TvbRange.le_int64

-- Display: Strike Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.display = function(value)
  return "Strike Price: "..value
end

-- Translate: Strike Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Strike Price
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.size
  local range = buffer(offset, length)
  local raw = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.parse(range)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.translate(raw)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol = {}

-- Size: Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size = 6

-- Display: Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Long: Symbol

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long = {}

-- Size: Symbol Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size = 8

-- Display: Symbol Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.display = function(value)
  return "Symbol Long: "..value
end

-- Dissect: Symbol Long
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol Short: Symbol

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short = {}

-- Size: Symbol Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.size = 6

-- Display: Symbol Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.display = function(value)
  return "Symbol Short: "..value
end

-- Dissect: Symbol Short
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.symbol_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time: Number of whole seconds from midnight Eastern Time

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time = {}

-- Size: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.size = 4

-- Parse: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.parse = TvbRange.le_uint

-- Store: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current = nil

-- Generated: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.generated = function(value, range, packet, parent)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.display(value)
  local time = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time, range, value, display)
  tree.set_generated(time)
end

-- Display: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.display = function(value)
  return "Time: "..value
end

-- Dissect: Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset = {}

-- Size: Time Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size = 4

-- Parse: Time Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of contracts traded

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume = {}

-- Size: Total Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.size = 4

-- Parse: Total Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Trade Date for the settlement

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date = {}

-- Size: Trade Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.size = 4

-- Parse: Trade Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Id: Cboe generated identifier of this trade. This identifier is guaranteed to be unique for
-- at least 7 calendar days.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id = {}

-- Size: Trade Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.size = 8

-- Parse: Trade Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.parse = TvbRange.le_uint64

-- Display: Trade Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.display = function(value)
  return "Trade Id: "..value
end

-- Dissect: Trade Id
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Timestamp: Date/Time on which the trade occurred, encoded as the number of nanoseconds
-- since the January 1st 1970 UTC (also known as the Unix epoch).

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp = {}

-- Size: Trade Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.size = 8

-- Parse: Trade Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.parse = TvbRange.le_uint64

-- Dissect: Trade Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_timestamp
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format == 3 then field = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_timestamp_utc end

  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanos = (value % UInt64(1000000000)):tonumber()
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Trading Mode: MMT Level level 2

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode = {}

-- Size: Trading Mode
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.size = 1

-- Parse: Trading Mode
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.parse = TvbRange.string

-- Display: Trading Mode
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.labels = {
  ["1"] = "Trading Mode: Undefined Auction (1)",
  ["2"] = "Trading Mode: Continuous Trading (2)",
  ["3"] = "Trading Mode: At Market Close Trading (3)",
  ["4"] = "Trading Mode: Out Of Main Session (4)",
  ["5"] = "Trading Mode: Trade Reporting On Exchange (5)",
  ["6"] = "Trading Mode: Trade Reporting Off Exchange (6)",
  ["7"] = "Trading Mode: Trade Reporting Systematic Internaliser (7)",
  ["O"] = "Trading Mode: Scheduled Opening Auction (O)",
  ["K"] = "Trading Mode: Scheduled Closing Auction (K)",
  ["I"] = "Trading Mode: Scheduled Intraday Auction (I)",
  ["U"] = "Trading Mode: Unscheduled Auction (U)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.labels[value] or "Trading Mode: Unknown("..value..")"
end

-- Dissect: Trading Mode
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trading_mode, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Transaction Category: MMT Levels 3.1

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category = {}

-- Size: Transaction Category
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.size = 1

-- Parse: Transaction Category
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.parse = TvbRange.string

-- Display: Transaction Category
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.labels = {
  ["D"] = "Transaction Category: Dark Trade (D)",
  ["R"] = "Transaction Category: Trade That Has Received Price Improvement (R)",
  ["Z"] = "Transaction Category: Packaged Trade (Z)",
  ["Y"] = "Transaction Category: Exchange For Physicals Trade (Y)",
  ["-"] = "Transaction Category: None Of The Above Apply (-)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.labels[value] or "Transaction Category: Unknown("..value..")"
end

-- Dissect: Transaction Category
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_category, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit = {}

-- Size: Unit
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.size = 1

-- Parse: Unit
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: Total volume of responses at this Price Level

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume = {}

-- Size: Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.size = 4

-- Parse: Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.parse = TvbRange.le_uint

-- Display: Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Width Type: R = Regular

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type = {}

-- Size: Width Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.size = 1

-- Parse: Width Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.parse = TvbRange.string

-- Display: Width Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.labels = {
  ["R"] = "Width Type: Regular (R)",
}

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.display = function(value)
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.labels[value] or "Width Type: Unknown("..value..")"
end

-- Dissect: Width Type
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.size
  local range = buffer(offset, length)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.width_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction End Time

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time = {}

-- Translate: Auction End Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.translate = function(auction_end_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + auction_end_offset
end

-- Display: Auction End Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.display = function(auction_end_offset, stored_time, packet)
  -- Raw display mode
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format == 0 then
    return "Auction End Time: "..(stored_time * 1000000000 + auction_end_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(auction_end_offset / 1000000000)
  local fraction = auction_end_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Auction End Time: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Auction End Time: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Auction End Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.size
  local range = buffer(offset, length)
  local auction_end_offset = range:le_uint()
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.translate(auction_end_offset, stored_time)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.display(auction_end_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_end_time, range, value, display)

  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.generated(stored_time, range, packet, parent)

  display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.display(auction_end_offset)
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_end_offset, range, auction_end_offset, display)

  return offset + length, value
end

-- Dissect: Auction End Time
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.dissect = function(buffer, offset, packet, parent)
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format ~= 0 then
    local stored_time = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current

    if stored_time ~= nil then
      return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.dissect(buffer, offset, packet, parent)
end

-- ***********************************************************************
-- Timestamp

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp = {}

-- Translate: Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.translate = function(time_offset, stored_time)
  return UInt64.new(stored_time) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.display = function(time_offset, stored_time, packet)
  -- Raw display mode
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format == 0 then
    return "Timestamp: "..(stored_time * 1000000000 + time_offset)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_time + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.composite = function(buffer, offset, stored_time, packet, parent)
  local length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.translate(time_offset, stored_time)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.display(time_offset, stored_time, packet)
  parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.timestamp, range, value, display)

  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.generated(stored_time, range, packet, parent)

  display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect = function(buffer, offset, packet, parent)
  if cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp_format ~= 0 then
    local stored_time = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current

    if stored_time ~= nil then
      return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.composite(buffer, offset, stored_time, packet, parent)
    end
  end

  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11
-----------------------------------------------------------------------

-- ***********************************************************************
-- Summary Flags

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags = {}

-- Size: Summary Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.size = 1

-- Parse: Summary Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.parse = TvbRange.le_uint

-- Display: Summary Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is High Price 1 flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "High Price 1"
  end
  -- Is Low Price 1 flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Low Price 1"
  end
  -- Is Open And Close Price flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Open And Close Price"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Summary Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.bits = function(range, value, packet, parent)

  -- High Price 1: 1 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.high_price_1, range, value)

  -- Unused 1: 1 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unused_1, range, value)

  -- Low Price 1: 1 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.low_price_1, range, value)

  -- Second Unused 1: 1 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.second_unused_1, range, value)

  -- Open And Close Price: 1 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.open_and_close_price, range, value)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unused_3, range, value)
end

-- Dissect: Summary Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.size
  local range = buffer(offset, size)
  local value = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.parse(range)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.summary_flags, range, display)

  if show.structs then
    cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- End Of Day Summary Message: The End of Day Summary is sent out right after trading ends for a
-- symbol and contains a summary of trading activity for that symbol for the day

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message = {}

-- Size: End Of Day Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.size

-- Display: End Of Day Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.dissect(buffer, index, packet, parent)

  -- Open Interest: Binary
  index, open_interest = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_interest.dissect(buffer, index, packet, parent)

  -- High Price: Binary Price
  index, high_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Binary Price
  index, low_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Binary Price
  index, open_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.open_price.dissect(buffer, index, packet, parent)

  -- Close Price: Binary Price
  index, close_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.close_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.total_volume.dissect(buffer, index, packet, parent)

  -- Block Volume: Binary
  index, block_volume = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.block_volume.dissect(buffer, index, packet, parent)

  -- Ecrp Volume: Binary
  index, ecrp_volume = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ecrp_volume.dissect(buffer, index, packet, parent)

  -- Summary Flags: Struct of 6 fields
  index, summary_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.summary_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.end_of_day_summary_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Message: Settlement messages are normally sent once per day per instrument after
-- settlement prices have been calculated for all applicable instruments on a given business date

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message = {}

-- Size: Settlement Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.size

-- Display: Settlement Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_date.dissect(buffer, index, packet, parent)

  -- Settlement Price: Binary Price
  index, settlement_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_price.dissect(buffer, index, packet, parent)

  -- Issue: Alphanumeric
  index, issue = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.issue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.settlement_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution is broken

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message = {}

-- Size: Trade Break Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size

-- Display: Trade Break Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Leg Group: Leg

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group = {}

-- Size: Leg Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.size

-- Display: Leg Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Leg Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.fields = function(buffer, offset, packet, parent, leg_group_index)
  local index = offset

  -- Implicit Leg Group Index
  if leg_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_group_index, leg_group_index)
    tree.set_generated(iteration)
  end

  -- Leg Symbol: Printable ASCII
  index, leg_symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_symbol.dissect(buffer, index, packet, parent)

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Leg Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.dissect = function(buffer, offset, packet, parent, leg_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.leg_group, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.fields(buffer, offset, packet, parent, leg_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.fields(buffer, offset, packet, parent, leg_group_index)
  end
end

-- ***********************************************************************
-- Complex Instrument Definition Message: A Complex Instrument Definition message represents a
-- complex instrument that is available to place orders

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message = {}

-- Calculate size of: Complex Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.size

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.size

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.size

  -- Calculate field size from count
  local leg_group_count = buffer(offset + index - 1, 1):uint()
  index = index + leg_group_count * 10

  return index
end

-- Display: Complex Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Complex Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Complex Instrument Id: Printable ASCII
  index, complex_instrument_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_id.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.dissect(buffer, index, packet, parent)

  -- Leg Count: Binary
  index, leg_count = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_count.dissect(buffer, index, packet, parent)

  -- Repeating: Leg Group
  for leg_group_index = 1, leg_count do
    index, leg_group = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.leg_group.dissect(buffer, index, packet, parent, leg_group_index)
  end

  return index
end

-- Dissect: Complex Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.complex_instrument_definition_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Instrument Definition Message: Options Instrument Definition

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message = {}

-- Size: Options Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.size

-- Display: Options Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Product Code Long: Alphanumeric
  index, product_code_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.dissect(buffer, index, packet, parent)

  -- Call Put: Alphanumeric
  index, call_put = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.call_put.dissect(buffer, index, packet, parent)

  -- Expiration Date: Binary Date
  index, expiration_date = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.dissect(buffer, index, packet, parent)

  -- Strike Price: Binary Long Price
  index, strike_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.strike_price.dissect(buffer, index, packet, parent)

  -- Contract Size: Binary
  index, contract_size = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.dissect(buffer, index, packet, parent)

  -- Listing State: Alphanumeric
  index, listing_state = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.dissect(buffer, index, packet, parent)

  -- Price Increment: Binary Long Price
  index, price_increment = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.options_instrument_definition_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Futures Instrument Definition Message: Futures Instrument Definition

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message = {}

-- Size: Futures Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.size

-- Display: Futures Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Futures Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Product Code Long: Alphanumeric
  index, product_code_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.dissect(buffer, index, packet, parent)

  -- Expiration Date: Binary Date
  index, expiration_date = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.expiration_date.dissect(buffer, index, packet, parent)

  -- Contract Size: Binary
  index, contract_size = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contract_size.dissect(buffer, index, packet, parent)

  -- Listing State: Alphanumeric
  index, listing_state = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.listing_state.dissect(buffer, index, packet, parent)

  -- Price Increment: Binary Long Price
  index, price_increment = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_increment.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Futures Instrument Definition Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.futures_instrument_definition_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Width Update Message: The Width Update message is used to communicate the opening quote width
-- multiplier

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message = {}

-- Size: Width Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.size

-- Display: Width Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Width Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Product Code Long: Alphanumeric
  index, product_code_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_long.dissect(buffer, index, packet, parent)

  -- Width Type: Alphanumeric
  index, width_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_type.dissect(buffer, index, packet, parent)

  -- Multiplier: Multiplier
  index, multiplier = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.multiplier.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Width Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.width_update_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Price Level Group: Price Level

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group = {}

-- Size: Price Level Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.size

-- Display: Price Level Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Price Level Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.fields = function(buffer, offset, packet, parent, price_level_group_index)
  local index = offset

  -- Implicit Price Level Group Index
  if price_level_group_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_group_index, price_level_group_index)
    tree.set_generated(iteration)
  end

  -- Price Level: Binary Long Price
  index, price_level = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level.dissect(buffer, index, packet, parent)

  -- Volume: Binary
  index, volume = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Price Level Group
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.dissect = function(buffer, offset, packet, parent, price_level_group_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.price_level_group, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.fields(buffer, offset, packet, parent, price_level_group_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.fields(buffer, offset, packet, parent, price_level_group_index)
  end
end

-- ***********************************************************************
-- Auction Liquidity Message: An Auction Liquidity Message is sent out for all AIM Auctions to give
-- an indication of the level of response to a given Auction

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message = {}

-- Calculate size of: Auction Liquidity Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size

  index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.size

  -- Calculate field size from count
  local price_level_group_count = buffer(offset + index - 1, 1):uint()
  index = index + price_level_group_count * 12

  return index
end

-- Display: Auction Liquidity Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Liquidity Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.dissect(buffer, index, packet, parent)

  -- Price Level Count: Binary
  index, price_level_count = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_count.dissect(buffer, index, packet, parent)

  -- Repeating: Price Level Group
  for price_level_group_index = 1, price_level_count do
    index, price_level_group = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_level_group.dissect(buffer, index, packet, parent, price_level_group_index)
  end

  return index
end

-- Dissect: Auction Liquidity Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_liquidity_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Execution Flags

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags = {}

-- Size: Execution Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.size

-- Display: Execution Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Execution Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.dissect(buffer, index, packet, parent)

  -- Ex Cum Dividend: Alphanumeric
  index, ex_cum_dividend = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.ex_cum_dividend.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade: Alphanumeric
  index, algorithmic_trade = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Execution Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.execution_flags, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Trade Message: Auction Trade messages are used to disseminate executions resulting from
-- an options auction

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message = {}

-- Size: Auction Trade Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.size

-- Display: Auction Trade Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Trade Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Contracts Long: Binary
  index, contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 4 fields
  index, execution_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Trade Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_trade_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Cancel Message: Auction Cancel messages are used to disseminate the cancellation of an
-- earlier Auction Notification message as a result of a user cancellation of the original order, a
-- user modification request to change the price or increase the original order quantity, or a
-- fading of the NBBO

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message = {}

-- Size: Auction Cancel Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size

-- Display: Auction Cancel Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Cancel Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Cancel Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_cancel_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Notification Message: Auction Notification messages are used to disseminate order details
-- of an auction

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message = {}

-- Size: Auction Notification Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_offset.size

-- Display: Auction Notification Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Notification Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Auction Id: Binary
  index, auction_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.dissect(buffer, index, packet, parent)

  -- Side: Alphanumeric
  index, side = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Contracts Long: Binary
  index, contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect(buffer, index, packet, parent)

  -- Customer Indicator: Alphanumeric
  index, customer_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.customer_indicator.dissect(buffer, index, packet, parent)

  -- Participant Id: Alphanumeric
  index, participant_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.participant_id.dissect(buffer, index, packet, parent)

  -- Auction End Offset: Binary
  index, auction_end_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_end_time.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Notification Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_notification_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Opening Auction Update Message: Opening Auction Update messages are used to disseminate price and
-- size information during the Opening and Re-Opening (halt) auctions

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message = {}

-- Size: Opening Auction Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.size

-- Display: Opening Auction Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Opening Auction Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Type: Alphanumeric
  index, auction_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_type.dissect(buffer, index, packet, parent)

  -- Reference Price: Binary Long Price
  index, reference_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reference_price.dissect(buffer, index, packet, parent)

  -- Buy Contracts: Binary
  index, buy_contracts = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.buy_contracts.dissect(buffer, index, packet, parent)

  -- Sell Contracts: Binary
  index, sell_contracts = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sell_contracts.dissect(buffer, index, packet, parent)

  -- Indicative Price: Binary Long Price
  index, indicative_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.indicative_price.dissect(buffer, index, packet, parent)

  -- Auction Only Price: Binary Long Price
  index, auction_only_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_only_price.dissect(buffer, index, packet, parent)

  -- Opening Condition: Alphanumeric
  index, opening_condition = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_condition.dissect(buffer, index, packet, parent)

  -- Composite Market Bid Price: Binary Long Price
  index, composite_market_bid_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_bid_price.dissect(buffer, index, packet, parent)

  -- Composite Market Offer Price: Binary Long Price
  index, composite_market_offer_price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.composite_market_offer_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Opening Auction Update Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.opening_auction_update_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Auction Summary Message: Auction Summary messages are used to disseminate the results of an
-- auction in a Cboe auction eligible security

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message = {}

-- Size: Auction Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size

-- Display: Auction Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Auction Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Auction Opening Type: Alphanumeric
  index, auction_opening_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_opening_type.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Contracts Long: Binary
  index, contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Auction Summary Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.auction_summary_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Fast Status Message: The Fast Status Message is used to indicate that Cboe Europe now consider
-- the given product to be in a Fast Market

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message = {}

-- Size: Fast Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.size

-- Display: Fast Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Fast Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Product Code Short: Alphanumeric
  index, product_code_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.product_code_short.dissect(buffer, index, packet, parent)

  -- Is Fast: Binary
  index, is_fast = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.is_fast.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Fast Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.fast_status_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a complex instrument.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message = {}

-- Size: Trading Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.size

-- Display: Trading Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Status: Alpha
  index, status = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alpha
  if show.padding then
    index, reserved_3 = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reserved_3.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End Message: The Transaction End message indicates that a transaction indicated by a
-- previous Transaction Begin message has completed

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message = {}

-- Size: Transaction End Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

-- Display: Transaction End Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_end_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin Message: The Transaction Begin message indicates any subsequent messages, up to
-- the accompanying Transaction End message, are all part of the same transaction block

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message = {}

-- Size: Transaction Begin Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

-- Display: Transaction Begin Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.transaction_begin_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- End Of Session: The End of Session message is sent for each unit when the unit shuts down

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session = {}

-- Size: End Of Session
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

-- Display: End Of Session
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.end_of_session, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Extended Trade Flags

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags = {}

-- Size: Extended Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.size

-- Display: Extended Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Extended Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.dissect(buffer, index, packet, parent)

  -- Negotiated Trade: Alphanumeric
  index, negotiated_trade = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.negotiated_trade.dissect(buffer, index, packet, parent)

  -- Crossing Trade: Alphanumeric
  index, crossing_trade = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.crossing_trade.dissect(buffer, index, packet, parent)

  -- Modification Indicator: Alphanumeric
  index, modification_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modification_indicator.dissect(buffer, index, packet, parent)

  -- Benchmark Reference Price Indicator: Alphanumeric
  index, benchmark_reference_price_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Special Dividend: Alphanumeric
  index, special_dividend = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.special_dividend.dissect(buffer, index, packet, parent)

  -- Off Book Automated Indicator: Alphanumeric
  index, off_book_automated_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.off_book_automated_indicator.dissect(buffer, index, packet, parent)

  -- Price Formation Discovery Process: Alphanumeric
  index, price_formation_discovery_process = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_formation_discovery_process.dissect(buffer, index, packet, parent)

  -- Algorithmic Indicator: Alphanumeric
  index, algorithmic_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_indicator.dissect(buffer, index, packet, parent)

  -- Publication Mode Deferral Reason: Alphanumeric
  index, publication_mode_deferral_reason = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.publication_mode_deferral_reason.dissect(buffer, index, packet, parent)

  -- Deferral Or Enrichment Type: Alphanumeric
  index, deferral_or_enrichment_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.deferral_or_enrichment_type.dissect(buffer, index, packet, parent)

  -- Duplicative Indicator: Alphanumeric
  index, duplicative_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.duplicative_indicator.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Extended Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.extended_trade_flags, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Extended Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message = {}

-- Size: Trade Extended Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.size

-- Display: Trade Extended Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Extended Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Contracts Extended: Binary
  index, contracts_extended = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_extended.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Trade Id: Binary
  index, trade_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_id.dissect(buffer, index, packet, parent)

  -- Trade Timestamp: Binary
  index, trade_timestamp = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_timestamp.dissect(buffer, index, packet, parent)

  -- Execution Venue: Alphanumeric
  index, execution_venue = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_venue.dissect(buffer, index, packet, parent)

  -- Currency: Alphanumeric
  index, currency = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.currency.dissect(buffer, index, packet, parent)

  -- Cboe Trade Flags: Alphanumeric
  index, cboe_trade_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cboe_trade_flags.dissect(buffer, index, packet, parent)

  -- Extended Trade Flags: Struct of 14 fields
  index, extended_trade_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.extended_trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Extended Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_extended_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Flags

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags = {}

-- Size: Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.size

-- Display: Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Market Mechanism: Alphanumeric
  index, market_mechanism = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.market_mechanism.dissect(buffer, index, packet, parent)

  -- Trading Mode: Alphanumeric
  index, trading_mode = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_mode.dissect(buffer, index, packet, parent)

  -- Transaction Category: Alphanumeric
  index, transaction_category = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_category.dissect(buffer, index, packet, parent)

  -- Benchmark Reference Price Indicator: Alphanumeric
  index, benchmark_reference_price_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.benchmark_reference_price_indicator.dissect(buffer, index, packet, parent)

  -- Algorithmic Trade: Alphanumeric
  index, algorithmic_trade = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.algorithmic_trade.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Flags
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_flags, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message = {}

-- Size: Trade Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.size

-- Display: Trade Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.dissect(buffer, index, packet, parent)

  -- Contracts Short: Binary
  index, contracts_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.dissect(buffer, index, packet, parent)

  -- Symbol: Alphanumeric
  index, symbol = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 5 fields
  index, trade_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of complex order
-- auctions on the Cboe complex book.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message = {}

-- Size: Trade Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.size

-- Display: Trade Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.dissect(buffer, index, packet, parent)

  -- Contracts Long: Binary
  index, contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Flags: Struct of 5 fields
  index, trade_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever an open order is completely
-- canceled. The Order Id refers to the Order Id of the original Add Order message.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message = {}

-- Size: Delete Order Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size

-- Display: Delete Order Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.size

-- Display: Modify Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Contracts Short: Binary
  index, contracts_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size

-- Display: Modify Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Contracts Long: Binary
  index, contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.contracts_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.size

-- Display: Reduce Size Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Contracts Short: Binary
  index, cancelled_contracts_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.size

-- Display: Reduce Size Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Cancelled Contracts Long: Binary
  index, cancelled_contracts_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.cancelled_contracts_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed At Price Size Message: Order Executed at Price/Size messages are sent when a
-- visible order on the Cboe book is executed in whole or in part at a different price than the
-- limit price on the original Add Order message or the limit order price in the latest Modify Order
-- message referencing the Order Id.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message = {}

-- Size: Order Executed At Price Size Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.size

-- Display: Order Executed At Price Size Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed At Price Size Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.dissect(buffer, index, packet, parent)

  -- Remaining Quantity: Binary
  index, remaining_quantity = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.remaining_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 4 fields
  index, execution_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed At Price Size Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_executed_at_price_size_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cboe book is
-- executed in whole or in part

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message = {}

-- Size: Order Executed Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.size

-- Display: Order Executed Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_id.dissect(buffer, index, packet, parent)

  -- Execution Flags: Struct of 4 fields
  index, execution_flags = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.execution_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.size

-- Display: Add Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity Short: Binary
  index, quantity_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity_short.dissect(buffer, index, packet, parent)

  -- Symbol Short: Alphanumeric
  index, symbol_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_short.dissect(buffer, index, packet, parent)

  -- Price Short: Binary Short Price
  index, price_short = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.size

-- Display: Add Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.side_indicator.dissect(buffer, index, packet, parent)

  -- Quantity: Binary
  index, quantity = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.quantity.dissect(buffer, index, packet, parent)

  -- Symbol Long: Alphanumeric
  index, symbol_long = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.symbol_long.dissect(buffer, index, packet, parent)

  -- Price: Binary Long Price
  index, price = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_offset.size

-- Display: Unit Clear Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is immediately generated and sent when there is a PITCH event for a
-- given clock second

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message = {}

-- Size: Time Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.size

-- Display: Time Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time: Binary
  index, time = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.dissect(buffer, index, packet, parent)

  -- Store Time Value
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current = time

  if not packet.visited then
    cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.current.time.last = time
  end

  return index
end

-- Dissect: Time Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.time_message, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.payload = {}

-- Dissect: Payload
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x40 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed At Price Size Message
  if message_type == 0x24 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.order_executed_at_price_size_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x41 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Extended Message
  if message_type == 0x32 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_extended_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session
  if message_type == 0x2D then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_session.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin Message
  if message_type == 0xBC then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_begin_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End Message
  if message_type == 0xBD then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.transaction_end_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Fast Status Message
  if message_type == 0xE2 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fast_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Summary Message
  if message_type == 0x96 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Opening Auction Update Message
  if message_type == 0xD1 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.opening_auction_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Notification Message
  if message_type == 0xAD then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_notification_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Cancel Message
  if message_type == 0xAE then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_cancel_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Trade Message
  if message_type == 0xDF then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_trade_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Auction Liquidity Message
  if message_type == 0xDE then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.auction_liquidity_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Width Update Message
  if message_type == 0xD2 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.width_update_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Futures Instrument Definition Message
  if message_type == 0xDA then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.futures_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Options Instrument Definition Message
  if message_type == 0xDB then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.options_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Complex Instrument Definition Message
  if message_type == 0xDC then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.complex_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Settlement Message
  if message_type == 0xB9 then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.settlement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Day Summary Message
  if message_type == 0xBA then
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.end_of_day_summary_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header = {}

-- Size: Message Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.size

-- Display: Message Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 32 values
  index, message_type = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_header, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message = {}

-- Read runtime size of: Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message_sequence_number, UInt64.new(cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 32 branches
  index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.message, buffer(offset, 0))
    local current = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.heartbeat = {}

-- Display: Heartbeat
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.messages = {}

-- Dispatch: Messages
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.messages.dispatch = {
  [0] = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header = {}

-- Size: Packet Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.size =
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.size + 
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.size

-- Display: Packet Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.fields.packet_header, buffer(offset, 0))
    local index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet = {}

-- Verify required size of Udp packet
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.size
end

-- Dissect Packet
cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.data(packet)
  if not packet.visited then
    data.time.frames[packet.number] = data.time.last
  end
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current = data.time.frames[packet.number]
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.init()
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.time.current = nil
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.current = nil
  cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.conversation.flows = {}
end

-- Dissector for Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11
function omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11, buffer(), omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.description, "("..buffer:len().." Bytes)")
  return cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 (Udp)
local function omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11
  omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11
omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11:register_heuristic("udp", omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11_udp_heuristic)

-- Register Cboe CedxDerivatives MulticastDepthOfBook Pitch 1.11 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cedxderivatives_multicastdepthofbook_pitch_v1_11)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.11
--   Date: Monday, February 27, 2023
--   Specification: Cboe Europe CEDX MCP Specification.pdf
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
