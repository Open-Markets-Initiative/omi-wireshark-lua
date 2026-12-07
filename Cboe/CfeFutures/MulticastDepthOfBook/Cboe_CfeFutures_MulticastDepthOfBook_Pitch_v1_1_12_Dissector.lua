-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Protocol
local omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12 = Proto("Omi.Cboe.CfeFutures.MulticastDepthOfBook.Pitch.v1.1.12", "Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12")

-- Protocol table
local cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Fields
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.block_volume = ProtoField.new("Block Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.blockvolume", ftypes.UINT32, nil, nil, nil, "Total number of block contracts traded for the day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.canceled_long_quantity = ProtoField.new("Canceled Long Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.canceledlongquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts canceled")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.canceled_short_quantity = ProtoField.new("Canceled Short Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.canceledshortquantity", ftypes.UINT16, nil, nil, nil, "Number of shares/contracts canceled")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.close_price = ProtoField.new("Close Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.closeprice", ftypes.DOUBLE, nil, nil, nil, "The last trade on the day (in any session) will set the Close Price for the day (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition = B or E) do not update Close Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.contract_date = ProtoField.new("Contract Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.contractdate", ftypes.UINT32, nil, nil, nil, "The date that should be used in describing the future's third party symbol and the measurement period of the contract")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.contract_size = ProtoField.new("Contract Size", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.contractsize", ftypes.UINT16, nil, nil, nil, "Contract size of Instrument.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.discount_factor = ProtoField.new("Discount Factor", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.discountfactor", ftypes.DOUBLE, nil, nil, nil, "Discount Factor (signed 64-bit decimal with 16 implied decimal places)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.ecrp_volume = ProtoField.new("Ecrp Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.ecrpvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded for the day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.epoch_utc = ProtoField.new("Epoch", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.epoch.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Number of whole seconds Since Epoch: 1.1.1970")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.epoch = ProtoField.new("Epoch", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.epoch", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Number of whole seconds Since Epoch: 1.1.1970")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.executed_quantity = ProtoField.new("Executed Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.executedquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts executed")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.execution_id = ProtoField.new("Execution Id", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.executionid", ftypes.UINT64, nil, nil, nil, "Cboe generated day-unique execution identifier of this execution. Execution Id is also referenced in the Trade Break message")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.expiration_date = ProtoField.new("Expiration Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.expirationdate", ftypes.UINT32, nil, nil, nil, "Expiration Date of Instrument.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.fed_funds_rate = ProtoField.new("Fed Funds Rate", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.fedfundsrate", ftypes.DOUBLE, nil, nil, nil, "Fed Funds rate of prior day (signed 64-bit number with 6 implied decimal places)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.future_leg = ProtoField.new("Future Leg", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.futureleg", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.futures_flags = ProtoField.new("Futures Flags", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.futuresflags", ftypes.UINT8, nil, nil, nil, "Bit 0 – Variance (1: Variance Future, 0: Standard Future)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price = ProtoField.new("High Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.highprice", ftypes.DOUBLE, nil, nil, nil, "The higher of highest bid price and highest trade price for the day. Block and ECRP trades (Trade Condition = B or E) do not update High Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price_is_bid = ProtoField.new("High Price Is Bid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.highpriceisbid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x02, "Set if high price was set by the highest bid")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price_valid = ProtoField.new("High Price Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.highpricevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x01, "Set if high price valid value")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.initial_strike = ProtoField.new("Initial Strike", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.initialstrike", ftypes.DOUBLE)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.issue = ProtoField.new("Issue", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.issue", ftypes.STRING, nil, nil, nil, "S = Initial Settlement, R = Re-issued Settlement")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_count = ProtoField.new("Leg Count", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.legcount", ftypes.UINT8, nil, nil, nil, "Values greater than 0 indicate this is a spread instrument.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_offset = ProtoField.new("Leg Offset", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.legoffset", ftypes.UINT8, nil, nil, nil, "Leg definitions, if any, begin at this offset from the beginning of the message. Possible values are 0 (no legs present) or 41 (spread instrument).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_ratio = ProtoField.new("Leg Ratio", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.legratio", ftypes.INT32, nil, nil, nil, "Leg ratio (positive for bid-side, negative for ask-side)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_symbol = ProtoField.new("Leg Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.legsymbol", ftypes.STRING, nil, nil, nil, "Symbol of leg.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.length = ProtoField.new("Length", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.length", ftypes.UINT16, nil, nil, nil, "Length of entire block of messages. Includes this header and Message Count messages to follow")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.listing_state = ProtoField.new("Listing State", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.listingstate", ftypes.STRING, nil, nil, nil, "A = Active , I = Inactive, T = Test")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.long_price = ProtoField.new("Long Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.longprice", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.long_quantity = ProtoField.new("Long Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.longquantity", ftypes.UINT32, nil, nil, nil, "Number of shares/contracts being added to the book (may be less than the number entered).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price = ProtoField.new("Low Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.lowprice", ftypes.DOUBLE, nil, nil, nil, "The lower of lowest offer price and lowest trade price for the day. Block and ECRP trades (Trade Condition = B or E) do not update Low Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price_is_offer = ProtoField.new("Low Price Is Offer", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.lowpriceisoffer", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x08, "Set if low price was set by the lowest offer")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price_valid = ProtoField.new("Low Price Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.lowpricevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x04, "Set if low price is a valid value")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_count = ProtoField.new("Message Count", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messagecount", ftypes.UINT8, nil, nil, nil, "Number of messages to follow this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_length = ProtoField.new("Message Length", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messagelength", ftypes.UINT8, nil, nil, nil, "Current Pitch message length")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_type = ProtoField.new("Message Type", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messagetype", ftypes.UINT8, nil, nil, nil, "Code identifying this message type")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference_utc = ProtoField.new("Midnight Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.midnightreference.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Midnight Central Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference = ProtoField.new("Midnight Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.midnightreference", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Midnight Central Time reference time for subsequent Time messages, expressed as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.num_elapsed_returns = ProtoField.new("Num Elapsed Returns", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.numelapsedreturns", ftypes.UINT16, nil, nil, nil, "Number of returns elapsed as of the beginning of the trading day")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.num_expected_prices = ProtoField.new("Num Expected Prices", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.numexpectedprices", ftypes.UINT16, nil, nil, nil, "Number of expected SP500 prices to be used for calculating returns during the life of the contract")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.offer_close_valid = ProtoField.new("Offer Close Valid", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.offerclosevalid", ftypes.UINT8, {[0]="No", [1]="Yes"}, base.DEC, 0x10, "Set if open price and close price contain valid values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.open_interest = ProtoField.new("Open Interest", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.openinterest", ftypes.UINT32, nil, nil, nil, "Prior Trade Date Open Interest for this symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.open_price = ProtoField.new("Open Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.openprice", ftypes.DOUBLE, nil, nil, nil, "The first trade on the day (in any session) will set the Open Price for the day (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition = B or E) do not update Open Price.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.order_id = ProtoField.new("Order Id", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.orderid", ftypes.UINT64, nil, nil, nil, "Day-specific identifier assigned to this order")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.previous_armvm = ProtoField.new("Previous Armvm", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.previousarmvm", ftypes.DOUBLE, nil, nil, nil, "ARMVM that was used to adjust the previous day settlement price (signed 64-bit decimal value with 6 implied decimal places)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.previous_settlement = ProtoField.new("Previous Settlement", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.previoussettlement", ftypes.DOUBLE, nil, nil, nil, "Previous day Settlement Value")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.price_increment = ProtoField.new("Price Increment", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.priceincrement", ftypes.DOUBLE, nil, nil, nil, "Minimum Price Increment")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.realized_variance = ProtoField.new("Realized Variance", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.realizedvariance", ftypes.DOUBLE, nil, nil, nil, "Realized Variance to date (signed 64-bit decimal with 8 implied decimal places)")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.report_symbol = ProtoField.new("Report Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.reportsymbol", ftypes.STRING, nil, nil, nil, "Symbol for product or underlying security.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reserved_2 = ProtoField.new("Reserved 2", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.reserved2", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reserved_3 = ProtoField.new("Reserved 3", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.sequence = ProtoField.new("Sequence", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.sequence", ftypes.UINT32, nil, nil, nil, "Sequence Number of the first message to follow this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.settlement_price = ProtoField.new("Settlement Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.settlementprice", ftypes.DOUBLE)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.short_price = ProtoField.new("Short Price", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.shortprice", ftypes.DOUBLE, nil, nil, nil, "The limit order price")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.short_quantity = ProtoField.new("Short Quantity", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.shortquantity", ftypes.UINT16, nil, nil, nil, "Number of shares/contracts being added to the book (may be less than the number entered).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.side_indicator = ProtoField.new("Side Indicator", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.sideindicator", ftypes.STRING, nil, nil, nil, "B = Buy Order S = Sell Order")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.standard = ProtoField.new("Standard", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.standard", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.summary_flags = ProtoField.new("Summary Flags", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.summaryflags", ftypes.STRING, nil, nil, nil, "Summary Flags bitfields")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.symbol = ProtoField.new("Symbol", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.symbol", ftypes.STRING, nil, nil, nil, "Six character, base 62 symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_offset = ProtoField.new("Time Offset", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.timeoffset", ftypes.UINT32, nil, nil, nil, "Nanosecond offset from last unit timestamp.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_reference = ProtoField.new("Time Reference", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.timereference", ftypes.UINT32, nil, nil, nil, "Number of whole seconds from midnight Central Time.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.total_volume = ProtoField.new("Total Volume", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.totalvolume", ftypes.UINT32, nil, nil, nil, "Total number of contracts traded for the day, including block and ECRP trades.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_condition = ProtoField.new("Trade Condition", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradecondition", ftypes.STRING, nil, nil, nil, "Options Only (byte not sent in Equities) (Space): Normal Trade S: Spread trade")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_date = ProtoField.new("Trade Date", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradedate", ftypes.UINT32, nil, nil, nil, "Current Trade Date")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trading_status = ProtoField.new("Trading Status", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradingstatus", ftypes.STRING, nil, nil, nil, "Trading Status Values")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit = ProtoField.new("Unit", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.unit", ftypes.UINT8, nil, nil, nil, "Unit that applies to messages included in this header")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_timestamp_utc = ProtoField.new("Unit Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.unittimestamp.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unit timestamp expressed as number of whole seconds since the Epoch (Midnight, January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_timestamp = ProtoField.new("Unit Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.unittimestamp", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unit timestamp expressed as number of whole seconds since the Epoch (Midnight, January 1, 1970 UTC).")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unused_3 = ProtoField.new("Unused 3", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.unused3", ftypes.UINT8, nil, base.DEC, 0xE0, "Reserved 5-7 Bits")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.variance = ProtoField.new("Variance", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.variance", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.variance_block_offset = ProtoField.new("Variance Block Offset", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.varianceblockoffset", ftypes.UINT8, nil, nil, nil, "Variance Future parameter block begins at this offset from the beginning of the message. Possible values are 0 (no Variance Block) or 41 (Variance Block present).")

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Framing
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message = ProtoField.new("Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.message", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_header = ProtoField.new("Message Header", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messageheader", ftypes.STRING)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.packet = ProtoField.new("Packet", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.packet", ftypes.STRING, nil, nil, nil, "Pitch Udp Packet")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.packet_header = ProtoField.new("Packet Header", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.packetheader", ftypes.STRING)

-- Cboe CfeFutures MulticastDepthOfBook 1.1.12 Application Messages
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.add_order_long_message = ProtoField.new("Add Order Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.addorderlongmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.add_order_short_message = ProtoField.new("Add Order Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.addordershortmessage", ftypes.STRING, nil, nil, nil, "An Add Order message represents a newly accepted visible order on the Cboe book.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.delete_order_message = ProtoField.new("Delete Order Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.deleteordermessage", ftypes.STRING, nil, nil, nil, "The Delete Order message is sent whenever an open order is completely canceled. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.end_of_day_summary_message = ProtoField.new("End Of Day Summary Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.endofdaysummarymessage", ftypes.STRING, nil, nil, nil, "The End of Day Summary is sent out right after trading ends for a symbol. No more Market Update messages will follow an End of Day Summary for a particular symbol.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.end_of_session_message = ProtoField.new("End Of Session Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.endofsessionmessage", ftypes.STRING, nil, nil, nil, "The End of Session message is sent for each unit when the unit shuts down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit may be received.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.futures_instrument_definition_message = ProtoField.new("Futures Instrument Definition Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.futuresinstrumentdefinitionmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.modify_order_long_message = ProtoField.new("Modify Order Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.modifyorderlongmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.modify_order_short_message = ProtoField.new("Modify Order Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.modifyordershortmessage", ftypes.STRING, nil, nil, nil, "The Modify Order message is sent whenever an open order is visibly modified. The Order Id refers to the Order Id of the original Add Order message.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.order_executed_message = ProtoField.new("Order Executed Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.orderexecutedmessage", ftypes.STRING, nil, nil, nil, "Order Executed messages are sent when a visible order on the Cfe book is executed in whole or in part.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reduce_size_long_message = ProtoField.new("Reduce Size Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.reducesizelongmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reduce_size_short_message = ProtoField.new("Reduce Size Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.reducesizeshortmessage", ftypes.STRING, nil, nil, nil, "Reduce Size messages are sent when a visible order on the Cboe book is partially reduced.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.settlement_message = ProtoField.new("Settlement Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.settlementmessage", ftypes.STRING, nil, nil, nil, "Settlement messages are normally sent once per day per instrument after settlement prices have been calculated for all applicable instruments on a given business date.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_message = ProtoField.new("Time Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.timemessage", ftypes.STRING, nil, nil, nil, "A Time message is sent whenever the source time for a unit passes over a second boundary.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_reference_message = ProtoField.new("Time Reference Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.timereferencemessage", ftypes.STRING, nil, nil, nil, "The Time Reference message is used to provide a midnight reference point for recipients of the feed. It is sent whenever the system starts up and when the system crosses a midnight boundary. All subsequent Time messages for the same unit will the use the last Midnight Reference until another Time Reference message is received for that unit.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_break_message = ProtoField.new("Trade Break Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradebreakmessage", ftypes.STRING, nil, nil, nil, "The Trade Break message is sent whenever an execution on Cfe is broken.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_long_message = ProtoField.new("Trade Long Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradelongmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_short_message = ProtoField.new("Trade Short Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradeshortmessage", ftypes.STRING, nil, nil, nil, "The Trade message provides information about executions of non-displayed orders on the Cboe book and routed executions to other trading centers.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trading_status_message = ProtoField.new("Trading Status Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.tradingstatusmessage", ftypes.STRING, nil, nil, nil, "The Trading Status message is used to indicate the current trading status of a security. A Trading Status message will be sent whenever a security's trading status changes.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.transaction_begin = ProtoField.new("Transaction Begin", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.transactionbegin", ftypes.STRING, nil, nil, nil, "The Transaction Begin message indicates any subsequent messages, up to the accompanying Transaction End message, are all part of the same transaction block.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.transaction_end = ProtoField.new("Transaction End", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.transactionend", ftypes.STRING, nil, nil, nil, "The Transaction End message indicates that a transaction indicated by a previous Transaction Begin message has completed.")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_clear_message = ProtoField.new("Unit Clear Message", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.unitclearmessage", ftypes.STRING, nil, nil, nil, "The Unit Clear message instructs feed recipients to clear all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at startup each day.")

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Generated Fields
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.future_leg_index = ProtoField.new("Future Leg Index", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.futurelegindex", ftypes.UINT16)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_index = ProtoField.new("Message Index", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messageindex", ftypes.UINT16)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.messagesequencenumber", ftypes.UINT64)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.timestamp = ProtoField.new("Timestamp", "cboe.cfefutures.multicastdepthofbook.pitch.v1.1.12.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 },
  { 4, "DateTime America/Chicago", 4 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format = 3

-- Offset of the source's zone from utc in seconds, as the reader states it
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset = 0


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Element Dissection Options
show.application_messages = true
show.repeating_groups = true
show.structs = true
show.headers = true
show.padding = false
show.indexes = true
show.sequences = true

-- Register Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Show Options
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_repeating_groups = Pref.bool("Show Repeating Groups", show.repeating_groups, "Parse and add Repeating Groups to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_padding = Pref.bool("Show Padding", show.padding, "Parse and add Padding to protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.zone_offset = Pref.string("America/Chicago Utc Offset", "", "Offset of America/Chicago from Utc, as +HH:MM. This protocol names that zone and not its offset: stated here, a time kept on its clock reads as an instant, and an instant reads on its clock")

-- Handle changed preferences
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_application_messages then
    show.application_messages = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_application_messages
  end
  if show.headers ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_headers then
    show.headers = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_headers
  end
  if show.padding ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_padding then
    show.padding = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_padding
  end
  if show.repeating_groups ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_repeating_groups then
    show.repeating_groups = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_repeating_groups
  end
  if show.structs ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_structs then
    show.structs = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_structs
  end
  if show.indexes ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_indexes then
    show.indexes = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_indexes
  end
  if show.sequences ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_sequences then
    show.sequences = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.show_sequences
  end
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format ~= omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.timestamp_format then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.timestamp_format
  end
  local sign, hours, minutes = string.match(omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.prefs.zone_offset, "^%s*([+-]?)(%d%d?):?(%d?%d?)%s*$")

  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset = 0

  if hours then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset = tonumber(hours) * 3600 + (tonumber(minutes) or 0) * 60
  end

  if sign == "-" then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset = -cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset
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
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation = {}
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.data = function(packet)
  local key = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.key(packet)
  local data = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.flows[key]
  if data == nil then
    data = { midnight_reference = { last = nil, frames = {} }, time_reference = { last = nil, frames = {} } }
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current = nil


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
-- Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Block Volume: Total number of block contracts traded for the day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume = {}

-- Size: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.size = 4

-- Parse: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.parse = TvbRange.le_uint

-- Display: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.display = function(value)
  return "Block Volume: "..value
end

-- Dissect: Block Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.block_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Long Quantity: Number of shares/contracts canceled

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity = {}

-- Size: Canceled Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.size = 4

-- Parse: Canceled Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.parse = TvbRange.le_uint

-- Display: Canceled Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.display = function(value)
  return "Canceled Long Quantity: "..value
end

-- Dissect: Canceled Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.canceled_long_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Canceled Short Quantity: Number of shares/contracts canceled

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity = {}

-- Size: Canceled Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.size = 2

-- Parse: Canceled Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.parse = TvbRange.le_uint

-- Display: Canceled Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.display = function(value)
  return "Canceled Short Quantity: "..value
end

-- Dissect: Canceled Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.canceled_short_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Close Price: The last trade on the day (in any session) will set the Close Price for the day
-- (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition = B or E) do not update
-- Close Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price = {}

-- Size: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.size = 8

-- Parse: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.parse = TvbRange.le_int64

-- Display: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.display = function(value)
  return "Close Price: "..value
end

-- Translate: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Close Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.close_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Date: The date that should be used in describing the future's third party symbol and the
-- measurement period of the contract

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date = {}

-- Size: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.size = 4

-- Parse: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.parse = TvbRange.le_uint

-- Display: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Contract Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Contract Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.contract_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Contract Size: Contract size of Instrument.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size = {}

-- Size: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.size = 2

-- Parse: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.parse = TvbRange.le_uint

-- Display: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.display = function(value)
  return "Contract Size: "..value
end

-- Dissect: Contract Size
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.contract_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Discount Factor: Discount Factor (signed 64-bit decimal with 16 implied decimal places)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor = {}

-- Size: Discount Factor
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.size = 8

-- Parse: Discount Factor
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.parse = TvbRange.le_int64

-- Display: Discount Factor
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.display = function(value)
  return "Discount Factor: "..value
end

-- Translate: Discount Factor
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.translate = function(raw)
  return raw:tonumber()/10000000000000000
end

-- Dissect: Discount Factor
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.discount_factor, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ecrp Volume: Total number of contracts traded for the day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume = {}

-- Size: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.size = 4

-- Parse: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.parse = TvbRange.le_uint

-- Display: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.display = function(value)
  return "Ecrp Volume: "..value
end

-- Dissect: Ecrp Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.ecrp_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Epoch: Number of whole seconds Since Epoch: 1.1.1970

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch = {}

-- Size: Epoch
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.size = 4

-- Parse: Epoch
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.parse = TvbRange.le_uint

-- Dissect: Epoch
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.epoch
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.epoch_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Executed Quantity: Number of shares/contracts executed

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity = {}

-- Size: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.size = 4

-- Parse: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.parse = TvbRange.le_uint

-- Display: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.display = function(value)
  return "Executed Quantity: "..value
end

-- Dissect: Executed Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.executed_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Execution Id: Cboe generated day-unique execution identifier of this execution. Execution Id is
-- also referenced in the Trade Break message

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id = {}

-- Size: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size = 8

-- Parse: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.parse = TvbRange.le_uint64

-- Display: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.display = function(value)
  return "Execution Id: "..value
end

-- Dissect: Execution Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.execution_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Expiration Date of Instrument.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date = {}

-- Size: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.size = 4

-- Parse: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.parse = TvbRange.le_uint

-- Display: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Expiration Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Expiration Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Fed Funds Rate: Fed Funds rate of prior day (signed 64-bit number with 6 implied decimal places)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate = {}

-- Size: Fed Funds Rate
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.size = 8

-- Parse: Fed Funds Rate
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.parse = TvbRange.le_int64

-- Display: Fed Funds Rate
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.display = function(value)
  return "Fed Funds Rate: "..value
end

-- Translate: Fed Funds Rate
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Fed Funds Rate
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.fed_funds_rate, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Futures Flags: Bit 0 – Variance (1: Variance Future, 0: Standard Future)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags = {}

-- Size: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.size = 1

-- Parse: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.parse = TvbRange.uint

-- Display: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.labels = {
  [0] = "Futures Flags: Standard (0)",
  [1] = "Futures Flags: Variance (1)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.labels[value] or "Futures Flags: Unknown("..value..")"
end

-- Dissect: Futures Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.futures_flags, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- High Price: The higher of highest bid price and highest trade price for the day. Block and ECRP
-- trades (Trade Condition = B or E) do not update High Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price = {}

-- Size: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.size = 8

-- Parse: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.parse = TvbRange.le_int64

-- Display: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.display = function(value)
  return "High Price: "..value
end

-- Translate: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: High Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Initial Strike

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike = {}

-- Size: Initial Strike
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.size = 8

-- Parse: Initial Strike
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.parse = TvbRange.le_int64

-- Display: Initial Strike
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.display = function(value)
  return "Initial Strike: "..value
end

-- Translate: Initial Strike
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Initial Strike
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.initial_strike, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Issue: S = Initial Settlement, R = Re-issued Settlement

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue = {}

-- Size: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.size = 1

-- Parse: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.parse = TvbRange.string

-- Display: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.labels = {
  ["S"] = "Issue: Initial Settlement (S)",
  ["R"] = "Issue: Reissued Settlement (R)",
  ["I"] = "Issue: Indicative Settlement (I)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.labels[value] or "Issue: Unknown("..value..")"
end

-- Dissect: Issue
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.issue, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Count: Values greater than 0 indicate this is a spread instrument.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count = {}

-- Size: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.size = 1

-- Parse: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.parse = TvbRange.uint

-- Display: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.display = function(value)
  return "Leg Count: "..value
end

-- Dissect: Leg Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Offset: Leg definitions, if any, begin at this offset from the beginning of the message.
-- Possible values are 0 (no legs present) or 41 (spread instrument).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset = {}

-- Size: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.size = 1

-- Parse: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.parse = TvbRange.uint

-- Display: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.display = function(value)
  return "Leg Offset: "..value
end

-- Dissect: Leg Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Ratio: Leg ratio (positive for bid-side, negative for ask-side)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio = {}

-- Size: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.size = 4

-- Parse: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.parse = TvbRange.le_int

-- Display: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.display = function(value)
  return "Leg Ratio: "..value
end

-- Dissect: Leg Ratio
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg Symbol: Symbol of leg.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol = {}

-- Size: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.size = 6

-- Display: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.display = function(value)
  return "Leg Symbol: "..value
end

-- Dissect: Leg Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.leg_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Length: Length of entire block of messages. Includes this header and Message Count messages to
-- follow

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length = {}

-- Size: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.size = 2

-- Parse: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.parse = TvbRange.le_uint

-- Display: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.display = function(value)
  return "Length: "..value
end

-- Dissect: Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Listing State: A = Active , I = Inactive, T = Test

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state = {}

-- Size: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.size = 1

-- Parse: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.parse = TvbRange.string

-- Display: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.labels = {
  ["A"] = "Listing State: Active (A)",
  ["I"] = "Listing State: Inactive (I)",
  ["T"] = "Listing State: Test (T)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.labels[value] or "Listing State: Unknown("..value..")"
end

-- Dissect: Listing State
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.listing_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Price: The limit order price

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price = {}

-- Size: Long Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.size = 8

-- Parse: Long Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.parse = TvbRange.le_int64

-- Display: Long Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.display = function(value)
  return "Long Price: "..value
end

-- Translate: Long Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Long Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.long_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Quantity: Number of shares/contracts being added to the book (may be less than the number
-- entered).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity = {}

-- Size: Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.size = 4

-- Parse: Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.parse = TvbRange.le_uint

-- Display: Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.display = function(value)
  return "Long Quantity: "..value
end

-- Dissect: Long Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.long_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Low Price: The lower of lowest offer price and lowest trade price for the day. Block and ECRP
-- trades (Trade Condition = B or E) do not update Low Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price = {}

-- Size: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.size = 8

-- Parse: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.parse = TvbRange.le_int64

-- Display: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.display = function(value)
  return "Low Price: "..value
end

-- Translate: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Low Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count = {}

-- Size: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.size = 1

-- Parse: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.parse = TvbRange.uint

-- Display: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Current Pitch message length

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length = {}

-- Size: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.size = 1

-- Parse: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.parse = TvbRange.uint

-- Display: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type = {}

-- Size: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.size = 1

-- Parse: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.parse = TvbRange.uint

-- Display: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.display = function(value)
  if value == 0xB1 then
    return "Message Type: Time Reference Message (0xB1)"
  end
  if value == 0x20 then
    return "Message Type: Time Message (0x20)"
  end
  if value == 0x97 then
    return "Message Type: Unit Clear Message (0x97)"
  end
  if value == 0xBB then
    return "Message Type: Futures Instrument Definition Message (0xBB)"
  end
  if value == 0x21 then
    return "Message Type: Add Order Long Message (0x21)"
  end
  if value == 0x22 then
    return "Message Type: Add Order Short Message (0x22)"
  end
  if value == 0x23 then
    return "Message Type: Order Executed Message (0x23)"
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
  if value == 0x2A then
    return "Message Type: Trade Long Message (0x2A)"
  end
  if value == 0x2B then
    return "Message Type: Trade Short Message (0x2B)"
  end
  if value == 0xBC then
    return "Message Type: Transaction Begin (0xBC)"
  end
  if value == 0xBD then
    return "Message Type: Transaction End (0xBD)"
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
  if value == 0x31 then
    return "Message Type: Trading Status Message (0x31)"
  end
  if value == 0x2D then
    return "Message Type: End Of Session Message (0x2D)"
  end

  return "Message Type: Unknown("..string.format("0x%02X", value)..")"
end

-- Dissect: Message Type
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Midnight Reference: Midnight Central Time reference time for subsequent Time messages, expressed
-- as number of whole seconds since the Epoch (Midnight January 1, 1970 UTC).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference = {}

-- Size: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.size = 4

-- Parse: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.parse = TvbRange.le_uint

-- Store: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.current = nil

-- Generated: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference_utc end
  local midnight_reference = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(midnight_reference)
end

-- Dissect: Midnight Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.midnight_reference_utc end

  local seconds = value

  -- Read on America/Chicago's clock: the instant moved by the offset the reader states for it
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 4 and cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset ~= 0 then
    local clock = seconds + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.zone_offset
    local item = tree.add(parent, field, range, NSTime.new(seconds, 0))
    item:set_text("Midnight Reference: "..os.date("!%Y-%m-%d %H:%M:%S", clock).." America/Chicago")
    return offset + length, value
  end

  tree.add(parent, field, range, NSTime.new(seconds, 0))

  return offset + length, value
end

-- ***********************************************************************
-- Num Elapsed Returns: Number of returns elapsed as of the beginning of the trading day

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns = {}

-- Size: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.size = 2

-- Parse: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.parse = TvbRange.le_uint

-- Display: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.display = function(value)
  return "Num Elapsed Returns: "..value
end

-- Dissect: Num Elapsed Returns
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.num_elapsed_returns, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Num Expected Prices: Number of expected SP500 prices to be used for calculating returns during
-- the life of the contract

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices = {}

-- Size: Num Expected Prices
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.size = 2

-- Parse: Num Expected Prices
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.parse = TvbRange.le_uint

-- Display: Num Expected Prices
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.display = function(value)
  return "Num Expected Prices: "..value
end

-- Dissect: Num Expected Prices
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.num_expected_prices, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Interest: Prior Trade Date Open Interest for this symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest = {}

-- Size: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.size = 4

-- Parse: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.parse = TvbRange.le_uint

-- Display: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.display = function(value)
  return "Open Interest: "..value
end

-- Dissect: Open Interest
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.open_interest, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open Price: The first trade on the day (in any session) will set the Open Price for the day
-- (valid only if Total Volume > 0). Block and ECRP trades (Trade Condition = B or E) do not update
-- Open Price.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price = {}

-- Size: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.size = 8

-- Parse: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.parse = TvbRange.le_int64

-- Display: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.display = function(value)
  return "Open Price: "..value
end

-- Translate: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Open Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.open_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: Day-specific identifier assigned to this order

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id = {}

-- Size: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size = 8

-- Parse: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.parse = TvbRange.le_uint64

-- Display: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Armvm: ARMVM that was used to adjust the previous day settlement price (signed 64-bit
-- decimal value with 6 implied decimal places)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm = {}

-- Size: Previous Armvm
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.size = 8

-- Parse: Previous Armvm
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.parse = TvbRange.le_int64

-- Display: Previous Armvm
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.display = function(value)
  return "Previous Armvm: "..value
end

-- Translate: Previous Armvm
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.translate = function(raw)
  return raw:tonumber()/1000000
end

-- Dissect: Previous Armvm
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.previous_armvm, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Previous Settlement: Previous day Settlement Value

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement = {}

-- Size: Previous Settlement
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.size = 8

-- Parse: Previous Settlement
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.parse = TvbRange.le_int64

-- Display: Previous Settlement
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.display = function(value)
  return "Previous Settlement: "..value
end

-- Translate: Previous Settlement
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Previous Settlement
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.previous_settlement, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Increment: Minimum Price Increment

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment = {}

-- Size: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.size = 8

-- Parse: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.parse = TvbRange.le_int64

-- Display: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.display = function(value)
  return "Price Increment: "..value
end

-- Translate: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Price Increment
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.price_increment, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Realized Variance: Realized Variance to date (signed 64-bit decimal with 8 implied decimal
-- places)

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance = {}

-- Size: Realized Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.size = 8

-- Parse: Realized Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.parse = TvbRange.le_int64

-- Display: Realized Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.display = function(value)
  return "Realized Variance: "..value
end

-- Translate: Realized Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.translate = function(raw)
  return raw:tonumber()/100000000
end

-- Dissect: Realized Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.realized_variance, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Report Symbol: Symbol for product or underlying security.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol = {}

-- Size: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.size = 6

-- Display: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.display = function(value)
  return "Report Symbol: "..value
end

-- Dissect: Report Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.report_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 2: Reserved

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2 = {}

-- Size: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.size = 2

-- Parse: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.parse = TvbRange.bytes

-- Display: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.display = function(value)
  return "Reserved 2: "..value
end

-- Dissect: Reserved 2
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.parse(range):tohex(false, " ")
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reserved_2, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3 = {}

-- Size: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.size = 3

-- Parse: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.parse(range):tohex(false, " ")
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence: Sequence Number of the first message to follow this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence = {}

-- Size: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.size = 4

-- Parse: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.parse = TvbRange.le_uint

-- Display: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.display = function(value)
  return "Sequence: "..value
end

-- Dissect: Sequence
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.sequence, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Settlement Price

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price = {}

-- Size: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.size = 8

-- Parse: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.parse = TvbRange.le_int64

-- Display: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.display = function(value)
  return "Settlement Price: "..value
end

-- Translate: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.translate = function(raw)
  return raw:tonumber()/10000
end

-- Dissect: Settlement Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.settlement_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Price: The limit order price

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price = {}

-- Size: Short Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.size = 2

-- Parse: Short Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.parse = TvbRange.le_int

-- Display: Short Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.display = function(value)
  return "Short Price: "..value
end

-- Translate: Short Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.translate = function(raw)
  return raw/100
end

-- Dissect: Short Price
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.size
  local range = buffer(offset, length)
  local raw = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.parse(range)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.translate(raw)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.short_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Short Quantity: Number of shares/contracts being added to the book (may be less than the number
-- entered).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity = {}

-- Size: Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.size = 2

-- Parse: Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.parse = TvbRange.le_uint

-- Display: Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.display = function(value)
  return "Short Quantity: "..value
end

-- Dissect: Short Quantity
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.short_quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side Indicator: B = Buy Order S = Sell Order

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator = {}

-- Size: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size = 1

-- Parse: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.parse = TvbRange.string

-- Display: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.labels = {
  ["B"] = "Side Indicator: Buy Order (B)",
  ["S"] = "Side Indicator: Sell Order (S)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.labels[value] or "Side Indicator: Unknown("..value..")"
end

-- Dissect: Side Indicator
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.side_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Six character, base 62 symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol = {}

-- Size: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size = 6

-- Display: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Offset: Nanosecond offset from last unit timestamp.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset = {}

-- Size: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size = 4

-- Parse: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.parse = TvbRange.le_uint

-- Display: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.display = function(value)
  return "Time Offset: "..value
end

-- Dissect: Time Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Time Reference: Number of whole seconds from midnight Central Time.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference = {}

-- Size: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.size = 4

-- Parse: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.parse = TvbRange.le_uint

-- Store: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = nil

-- Generated: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.generated = function(value, range, packet, parent)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.display(value)
  local time_reference = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_reference, range, value, display)
  tree.set_generated(time_reference)
end

-- Display: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.display = function(value)
  return "Time Reference: "..value
end

-- Dissect: Time Reference
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_reference, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Volume: Total number of contracts traded for the day, including block and ECRP trades.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume = {}

-- Size: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.size = 4

-- Parse: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.parse = TvbRange.le_uint

-- Display: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.display = function(value)
  return "Total Volume: "..value
end

-- Dissect: Total Volume
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.total_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Options Only (byte not sent in Equities) (Space): Normal Trade S: Spread trade

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition = {}

-- Size: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.size = 1

-- Parse: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.display = function(value)
  if value == " " then
    return "Trade Condition: Normal Trade (<whitespace>)"
  end
  if value == "O" then
    return "Trade Condition: Opening Trade (O)"
  end
  if value == "S" then
    return "Trade Condition: Spread Trade (S)"
  end
  if value == "B" then
    return "Trade Condition: Block Trade (B)"
  end
  if value == "E" then
    return "Trade Condition: Ecrp Trade (E)"
  end

  return "Trade Condition: Unknown("..value..")"
end

-- Dissect: Trade Condition
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Date: Current Trade Date

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date = {}

-- Size: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.size = 4

-- Parse: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.parse = TvbRange.le_uint

-- Display: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.display = function(value)
  local year = math.floor(value / 10000)
  local month = math.floor(value / 100) % 100
  local day = value % 100
  return string.format("Trade Date: %04d-%02d-%02d", year, month, day)
end

-- Dissect: Trade Date
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Status: Trading Status Values

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status = {}

-- Size: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.size = 1

-- Parse: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.parse = TvbRange.string

-- Display: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.labels = {
  ["H"] = "Trading Status: Halted (H)",
  ["Q"] = "Trading Status: Quote Only (Q)",
  ["S"] = "Trading Status: Exchange Specific Suspension (S)",
  ["T"] = "Trading Status: Trading (T)",
}

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.display = function(value)
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.labels[value] or "Trading Status: Unknown("..value..")"
end

-- Dissect: Trading Status
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trading_status, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit: Unit that applies to messages included in this header

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit = {}

-- Size: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.size = 1

-- Parse: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.parse = TvbRange.uint

-- Display: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.display = function(value)
  return "Unit: "..value
end

-- Dissect: Unit
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unit Timestamp: Unit timestamp expressed as number of whole seconds since the Epoch (Midnight,
-- January 1, 1970 UTC).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp = {}

-- Size: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.size = 4

-- Parse: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.parse = TvbRange.le_uint

-- Dissect: Unit Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_timestamp
  if cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 3 then field = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_timestamp_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Variance Block Offset: Variance Future parameter block begins at this offset from the beginning
-- of the message. Possible values are 0 (no Variance Block) or 41 (Variance Block present).

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset = {}

-- Size: Variance Block Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.size = 1

-- Parse: Variance Block Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.parse = TvbRange.uint

-- Display: Variance Block Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.display = function(value)
  return "Variance Block Offset: "..value
end

-- Dissect: Variance Block Offset
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.dissect = function(buffer, offset, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.size
  local range = buffer(offset, length)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.variance_block_offset, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp = {}

-- Translate: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.translate = function(time_offset, stored_midnight_reference, stored_time_reference)
  return (UInt64.new(stored_midnight_reference) + stored_time_reference) * 1000000000 + time_offset
end

-- Display: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.display = function(time_offset, stored_midnight_reference, stored_time_reference)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_midnight_reference + stored_time_reference + math.floor(time_offset / 1000000000)
  local fraction = time_offset % 1000000000

  local format = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.composite = function(buffer, offset, stored_midnight_reference, stored_time_reference, packet, parent)
  local length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size
  local range = buffer(offset, length)
  local time_offset = range:le_uint()
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.translate(time_offset, stored_midnight_reference, stored_time_reference)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.display(time_offset, stored_midnight_reference, stored_time_reference)
  parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.timestamp, range, value, display)

  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.generated(stored_time_reference, range, packet, parent)

  display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.display(time_offset)
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_offset, range, time_offset, display)

  return offset + length, value
end

-- Dissect: Timestamp
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect = function(buffer, offset, packet, parent)
  local stored_midnight_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.current
  local stored_time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current

  if stored_midnight_reference ~= nil and stored_time_reference ~= nil then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.composite(buffer, offset, stored_midnight_reference, stored_time_reference, packet, parent)
  end

  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session Message: The End of Session message is sent for each unit when the unit shuts
-- down. No more sequenced messages will be delivered for this unit, but heartbeats from the unit
-- may be received.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message = {}

-- Size: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size

-- Display: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Session Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.end_of_session_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Status Message: The Trading Status message is used to indicate the current trading status
-- of a security. A Trading Status message will be sent whenever a security's trading status
-- changes.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message = {}

-- Size: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.size

-- Display: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Reserved 2: Alpha
  if show.padding then
    index, reserved_2 = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_2.size
  end

  -- Trading Status: Alpha
  index, trading_status = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status.dissect(buffer, index, packet, parent)

  -- Reserved 3: Alphanumeric
  if show.padding then
    index, reserved_3 = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.dissect(buffer, index, packet, parent)
  else
    index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reserved_3.size
  end

  return index
end

-- Dissect: Trading Status Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trading_status_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Summary Flags: Summary Flags bitfields

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags = {}

-- Size: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.size = 1

-- Parse: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.parse = TvbRange.le_uint

-- Display: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.display = function(range, value, packet, parent)
  local flags = {}

  -- Is High Price Valid flag set?
  if bit.band(value, 0x01) ~= 0 then
    flags[#flags + 1] = "High Price Valid"
  end
  -- Is High Price Is Bid flag set?
  if bit.band(value, 0x02) ~= 0 then
    flags[#flags + 1] = "High Price Is Bid"
  end
  -- Is Low Price Valid flag set?
  if bit.band(value, 0x04) ~= 0 then
    flags[#flags + 1] = "Low Price Valid"
  end
  -- Is Low Price Is Offer flag set?
  if bit.band(value, 0x08) ~= 0 then
    flags[#flags + 1] = "Low Price Is Offer"
  end
  -- Is Offer Close Valid flag set?
  if bit.band(value, 0x10) ~= 0 then
    flags[#flags + 1] = "Offer Close Valid"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.bits = function(range, value, packet, parent)

  -- High Price Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price_valid, range, value)

  -- High Price Is Bid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.high_price_is_bid, range, value)

  -- Low Price Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price_valid, range, value)

  -- Low Price Is Offer: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.low_price_is_offer, range, value)

  -- Offer Close Valid: 1 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.offer_close_valid, range, value)

  -- Unused 3: 3 Bit
  tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unused_3, range, value)
end

-- Dissect: Summary Flags
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.dissect = function(buffer, offset, packet, parent)
  local size = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.size
  local range = buffer(offset, size)
  local value = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.parse(range)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.display(range, value, packet, parent)
  local element = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.summary_flags, range, display)

  if show.structs then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- End Of Day Summary Message: The End of Day Summary is sent out right after trading ends for a
-- symbol. No more Market Update messages will follow an End of Day Summary for a particular symbol.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message = {}

-- Size: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.size

-- Display: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.dissect(buffer, index, packet, parent)

  -- Open Interest: Binary
  index, open_interest = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_interest.dissect(buffer, index, packet, parent)

  -- High Price: Binary Price
  index, high_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.high_price.dissect(buffer, index, packet, parent)

  -- Low Price: Binary Price
  index, low_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.low_price.dissect(buffer, index, packet, parent)

  -- Open Price: Binary Price
  index, open_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.open_price.dissect(buffer, index, packet, parent)

  -- Close Price: Binary Price
  index, close_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.close_price.dissect(buffer, index, packet, parent)

  -- Total Volume: Binary
  index, total_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.total_volume.dissect(buffer, index, packet, parent)

  -- Block Volume: Binary
  index, block_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.block_volume.dissect(buffer, index, packet, parent)

  -- Ecrp Volume: Binary
  index, ecrp_volume = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.ecrp_volume.dissect(buffer, index, packet, parent)

  -- Summary Flags: Struct of 6 fields
  index, summary_flags = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.summary_flags.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Day Summary Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.end_of_day_summary_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Settlement Message: Settlement messages are normally sent once per day per instrument after
-- settlement prices have been calculated for all applicable instruments on a given business date.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message = {}

-- Size: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.size

-- Display: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.dissect(buffer, index, packet, parent)

  -- Settlement Price: Binary Price
  index, settlement_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_price.dissect(buffer, index, packet, parent)

  -- Issue: Alphanumeric
  index, issue = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.issue.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Settlement Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.settlement_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Break Message: The Trade Break message is sent whenever an execution on Cfe is broken.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message = {}

-- Size: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size

-- Display: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Break Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_break_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction End: The Transaction End message indicates that a transaction indicated by a previous
-- Transaction Begin message has completed.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end = {}

-- Size: Transaction End
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size

-- Display: Transaction End
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction End
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction End
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.transaction_end, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Transaction Begin: The Transaction Begin message indicates any subsequent messages, up to the
-- accompanying Transaction End message, are all part of the same transaction block.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin = {}

-- Size: Transaction Begin
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size

-- Display: Transaction Begin
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Transaction Begin
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Transaction Begin
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.transaction_begin, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Short Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message = {}

-- Size: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.size

-- Display: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.dissect(buffer, index, packet, parent)

  -- Short Quantity: Binary
  index, short_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Short Price: Binary Short Price
  index, short_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Long Message: The Trade message provides information about executions of non-displayed
-- orders on the Cboe book and routed executions to other trading centers.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message = {}

-- Size: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.size

-- Display: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.dissect(buffer, index, packet, parent)

  -- Long Quantity: Binary
  index, long_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Long Price: Binary Long Price
  index, long_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.trade_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Delete Order Message: The Delete Order message is sent whenever an open order is completely
-- canceled. The Order Id refers to the Order Id of the original Add Order message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message = {}

-- Size: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size

-- Display: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Delete Order Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.delete_order_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Short Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message = {}

-- Size: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.size

-- Display: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Short Quantity: Binary
  index, short_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.dissect(buffer, index, packet, parent)

  -- Short Price: Binary Short Price
  index, short_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.modify_order_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Modify Order Long Message: The Modify Order message is sent whenever an open order is visibly
-- modified. The Order Id refers to the Order Id of the original Add Order message.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message = {}

-- Size: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.size

-- Display: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Long Quantity: Binary
  index, long_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.dissect(buffer, index, packet, parent)

  -- Long Price: Binary Long Price
  index, long_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Modify Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.modify_order_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Short Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message = {}

-- Size: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.size

-- Display: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Short Quantity: Binary
  index, canceled_short_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_short_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reduce_size_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Reduce Size Long Message: Reduce Size messages are sent when a visible order on the Cboe book is
-- partially reduced.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message = {}

-- Size: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.size

-- Display: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Canceled Long Quantity: Binary
  index, canceled_long_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.canceled_long_quantity.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Reduce Size Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.reduce_size_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Executed Message: Order Executed messages are sent when a visible order on the Cfe book is
-- executed in whole or in part.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message = {}

-- Size: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.size

-- Display: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Executed Quantity: Binary
  index, executed_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.executed_quantity.dissect(buffer, index, packet, parent)

  -- Execution Id: Binary
  index, execution_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.execution_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alphanumeric
  index, trade_condition = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_condition.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Executed Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.order_executed_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Short Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message = {}

-- Size: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.size

-- Display: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.dissect(buffer, index, packet, parent)

  -- Short Quantity: Binary
  index, short_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Short Price: Binary Short Price
  index, short_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.short_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Short Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.add_order_short_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Long Message: An Add Order message represents a newly accepted visible order on the
-- Cboe book.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message = {}

-- Size: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.size

-- Display: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Binary
  index, order_id = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_id.dissect(buffer, index, packet, parent)

  -- Side Indicator: Alphanumeric
  index, side_indicator = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.side_indicator.dissect(buffer, index, packet, parent)

  -- Long Quantity: Binary
  index, long_quantity = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_quantity.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Long Price: Binary Long Price
  index, long_price = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.long_price.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Long Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.add_order_long_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Future Leg

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg = {}

-- Size: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.size

-- Display: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.fields = function(buffer, offset, packet, parent, future_leg_index)
  local index = offset

  -- Implicit Future Leg Index
  if future_leg_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.future_leg_index, future_leg_index)
    tree.set_generated(iteration)
  end

  -- Leg Ratio: Signed Binary
  index, leg_ratio = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_ratio.dissect(buffer, index, packet, parent)

  -- Leg Symbol: Alphanumeric
  index, leg_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_symbol.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Future Leg
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.dissect = function(buffer, offset, packet, parent, future_leg_index)
  if show.repeating_groups then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.future_leg, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.fields(buffer, offset, packet, parent, future_leg_index)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.fields(buffer, offset, packet, parent, future_leg_index)
  end
end

-- ***********************************************************************
-- Variance

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance = {}

-- Calculate size of: Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.size

  -- Calculate field size from count
  local future_leg_count = buffer(offset + index - 59, 1):uint()
  index = index + future_leg_count * 10

  return index
end

-- Display: Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Realized Variance: Signed Binary
  index, realized_variance = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.realized_variance.dissect(buffer, index, packet, parent)

  -- Num Expected Prices: Binary
  index, num_expected_prices = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_expected_prices.dissect(buffer, index, packet, parent)

  -- Num Elapsed Returns: Binary
  index, num_elapsed_returns = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.num_elapsed_returns.dissect(buffer, index, packet, parent)

  -- Previous Settlement: Binary Price
  index, previous_settlement = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_settlement.dissect(buffer, index, packet, parent)

  -- Discount Factor: Signed Binary
  index, discount_factor = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.discount_factor.dissect(buffer, index, packet, parent)

  -- Initial Strike: Binary Price
  index, initial_strike = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.initial_strike.dissect(buffer, index, packet, parent)

  -- Previous Armvm: Signed Binary
  index, previous_armvm = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.previous_armvm.dissect(buffer, index, packet, parent)

  -- Fed Funds Rate: Signed Binary
  index, fed_funds_rate = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fed_funds_rate.dissect(buffer, index, packet, parent)

  -- Dependency element: Leg Count
  local leg_count = buffer(offset - 7, 1):uint()

  -- Repeating: Future Leg
  for future_leg_index = 1, leg_count do
    index, future_leg = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.dissect(buffer, index, packet, parent, future_leg_index)
  end

  return index
end

-- Dissect: Variance
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.variance, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Standard

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard = {}

-- Calculate size of: Standard
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.size = function(buffer, offset)
  local index = 0

  -- Calculate field size from count
  local future_leg_count = buffer(offset + index - 7, 1):uint()
  index = index + future_leg_count * 10

  return index
end

-- Display: Standard
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Standard
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Leg Count
  local leg_count = buffer(offset - 7, 1):uint()

  -- Repeating: Future Leg
  for future_leg_index = 1, leg_count do
    index, future_leg = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_leg.dissect(buffer, index, packet, parent, future_leg_index)
  end

  return index
end

-- Dissect: Standard
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.dissect = function(buffer, offset, packet, parent)
  if show.structs then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.standard, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Future Block: Branch

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block = {}

-- Dispatch: Future Block
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block.dispatch = {
  [0] = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.standard.dissect,
  [1] = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance.dissect,
}

-- Dissect: Future Block
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block.dissect = function(buffer, offset, packet, parent, futures_flags)
  local dissect = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block.dispatch[futures_flags]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Futures Instrument Definition Message: The Unit Clear message instructs feed recipients to clear
-- all orders for the Cboe book in the unit specified in the Sequenced Unit Header. This message
-- will be sent at startup each day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message = {}

-- Calculate size of: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.size = function(buffer, offset)
  local index = 0

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.size

  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.size

  -- Calculate runtime size of Future Block field
  local future_block_offset = offset + index
  local future_block_type = buffer(future_block_offset - 23, 1):uint()
  index = index + cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block.size(buffer, future_block_offset, future_block_type)

  return index
end

-- Display: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Symbol: Printable ASCII
  index, symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.symbol.dissect(buffer, index, packet, parent)

  -- Unit Timestamp: Binary
  index, unit_timestamp = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_timestamp.dissect(buffer, index, packet, parent)

  -- Report Symbol: Alphanumeric
  index, report_symbol = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.report_symbol.dissect(buffer, index, packet, parent)

  -- Futures Flags: Binary
  index, futures_flags = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_flags.dissect(buffer, index, packet, parent)

  -- Expiration Date: Binary Date
  index, expiration_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.expiration_date.dissect(buffer, index, packet, parent)

  -- Contract Size: Binary
  index, contract_size = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_size.dissect(buffer, index, packet, parent)

  -- Listing State: Alphanumeric
  index, listing_state = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.listing_state.dissect(buffer, index, packet, parent)

  -- Price Increment: Binary Price
  index, price_increment = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.price_increment.dissect(buffer, index, packet, parent)

  -- Leg Count: Binary
  index, leg_count = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_count.dissect(buffer, index, packet, parent)

  -- Leg Offset: Binary
  index, leg_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.leg_offset.dissect(buffer, index, packet, parent)

  -- Variance Block Offset: Binary
  index, variance_block_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.variance_block_offset.dissect(buffer, index, packet, parent)

  -- Contract Date: Binary Date
  index, contract_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.contract_date.dissect(buffer, index, packet, parent)

  -- Future Block: Runtime Type with 2 branches
  index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.future_block.dissect(buffer, index, packet, parent, futures_flags)

  return index
end

-- Dissect: Futures Instrument Definition Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.futures_instrument_definition_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Unit Clear Message: The Unit Clear message instructs feed recipients to clear all orders for the
-- Cboe book in the unit specified in the Sequenced Unit Header. This message will be sent at
-- startup each day.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message = {}

-- Size: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size

-- Display: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Unit Clear Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.unit_clear_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Message: A Time message is sent whenever the source time for a unit passes over a second
-- boundary.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message = {}

-- Size: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.size

-- Display: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Time Reference: Binary
  index, time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.dissect(buffer, index, packet, parent)

  -- Store Time Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = time_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current.time_reference.last = time_reference
  end

  -- Epoch: Binary
  index, epoch = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.epoch.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Time Reference Message: The Time Reference message is used to provide a midnight reference point
-- for recipients of the feed. It is sent whenever the system starts up and when the system crosses
-- a midnight boundary. All subsequent Time messages for the same unit will the use the last
-- Midnight Reference until another Time Reference message is received for that unit.

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message = {}

-- Size: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_offset.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.size

-- Display: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Midnight Reference: Binary
  index, midnight_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.dissect(buffer, index, packet, parent)

  -- Store Midnight Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.current = midnight_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current.midnight_reference.last = midnight_reference
  end

  -- Time Reference: Binary
  index, time_reference = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.dissect(buffer, index, packet, parent)

  -- Store Time Reference Value
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = time_reference

  if not packet.visited then
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current.time_reference.last = time_reference
  end

  -- Time Offset: Binary
  index, time_offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.timestamp.dissect(buffer, index, packet, parent)

  -- Trade Date: Binary Date
  index, trade_date = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_date.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Time Reference Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.time_reference_message, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.payload = {}

-- Dissect: Payload
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.payload.dissect = function(buffer, offset, packet, parent, message_type)
  -- Dissect Time Reference Message
  if message_type == 0xB1 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Time Message
  if message_type == 0x20 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Unit Clear Message
  if message_type == 0x97 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit_clear_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Futures Instrument Definition Message
  if message_type == 0xBB then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.futures_instrument_definition_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Long Message
  if message_type == 0x21 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Add Order Short Message
  if message_type == 0x22 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.add_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Order Executed Message
  if message_type == 0x23 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.order_executed_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Long Message
  if message_type == 0x25 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Reduce Size Short Message
  if message_type == 0x26 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.reduce_size_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Long Message
  if message_type == 0x27 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Modify Order Short Message
  if message_type == 0x28 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.modify_order_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Delete Order Message
  if message_type == 0x29 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.delete_order_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Long Message
  if message_type == 0x2A then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_long_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Short Message
  if message_type == 0x2B then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_short_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction Begin
  if message_type == 0xBC then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_begin.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Transaction End
  if message_type == 0xBD then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.transaction_end.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trade Break Message
  if message_type == 0x2C then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trade_break_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Settlement Message
  if message_type == 0xB9 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.settlement_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Day Summary Message
  if message_type == 0xBA then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_day_summary_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect Trading Status Message
  if message_type == 0x31 then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.trading_status_message.dissect(buffer, offset, packet, parent)
  end
  -- Dissect End Of Session Message
  if message_type == 0x2D then
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.end_of_session_message.dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header = {}

-- Size: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.size

-- Display: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 1 Byte Unsigned Fixed Width Integer
  index, message_length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Unsigned Fixed Width Integer Enum with 21 values
  index, message_type = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_header, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message = {}

-- Read runtime size of: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 1):uint()

  return message_length
end

-- Display: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message_sequence_number, UInt64.new(cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):uint()

  -- Payload: Runtime Type with 21 branches
  index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.message, buffer(offset, 0))
    local current = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- Heartbeat: Cboe Pitch heartbeat packet

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.heartbeat = {}

-- Display: Heartbeat
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.messages = {}

-- Dispatch: Messages
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.messages.dispatch = {
  [0] = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.heartbeat.dissect,
}

-- Dissect: Messages
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.messages.dispatch[message_count]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  -- Repeating: Message
  for message_index = 1, message_count do

    -- Dependency element: Message Length
    local message_length = buffer(offset, 1):uint()

    -- Message: Struct of 2 fields
    offset = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header = {}

-- Size: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.size =
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.size + 
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.size

-- Display: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Length: 2 Byte Unsigned Fixed Width Integer
  index, length = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.length.dissect(buffer, index, packet, parent)

  -- Message Count: 1 Byte Unsigned Fixed Width Integer
  index, message_count = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.message_count.dissect(buffer, index, packet, parent)

  -- Unit: 1 Byte Unsigned Fixed Width Integer
  index, unit = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.unit.dissect(buffer, index, packet, parent)

  -- Sequence: 4 Byte Unsigned Fixed Width Integer
  index, sequence = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.sequence.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_sequence = sequence

  return index
end

-- Dissect: Packet Header
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.fields.packet_header, buffer(offset, 0))
    local index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Pitch Udp Packet

cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet = {}

-- Verify required size of Udp packet
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet.requiredsize = function(buffer)
  return buffer:len() >= cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.size
end

-- Dissect Packet
cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.data(packet)
  if not packet.visited then
    data.midnight_reference.frames[packet.number] = data.midnight_reference.last
    data.time_reference.frames[packet.number] = data.time_reference.last
    data.time_reference.frames[packet.number] = data.time_reference.last
  end
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.current = data.midnight_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = data.time_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = data.time_reference.frames[packet.number]
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 4 fields
  index, packet_header = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 6, 1):uint()

  -- Messages: Runtime Type with 2 branches
  index = cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.init()
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.midnight_reference.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.time_reference.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.current = nil
  cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.conversation.flows = {}
end

-- Dissector for Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12
function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12, buffer(), omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.description, "("..buffer:len().." Bytes)")
  return cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 (Udp)
local function omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12
  omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12
omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12:register_heuristic("udp", omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12_udp_heuristic)

-- Register Cboe CfeFutures MulticastDepthOfBook Pitch 1.1.12 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_cboe_cfefutures_multicastdepthofbook_pitch_v1_1_12)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: Chicago Board Options Exchange
--   Version: 1.1.12
--   Date: Tuesday, January 12, 2021
--   Specification: CBOE_FUTURES_EXCHANGE_MULTICAST_PITCH_SPECIFICATION.pdf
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
