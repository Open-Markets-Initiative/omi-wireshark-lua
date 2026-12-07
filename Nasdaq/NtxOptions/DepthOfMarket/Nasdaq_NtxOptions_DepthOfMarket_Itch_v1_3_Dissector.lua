-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Protocol
local omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3 = Proto("Omi.Nasdaq.NtxOptions.DepthOfMarket.Itch.v1.3", "Nasdaq NtxOptions DepthOfMarket Itch 1.3")

-- Protocol table
local nasdaq_ntxoptions_depthofmarket_itch_v1_3 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Fields
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask = ProtoField.new("Ask", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.ask", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_price = ProtoField.new("Ask Price", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.askprice", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the new quote. NOTE: When converted to a decimal format, this price is in fixed point format with 3 whole number places followed by 2 decimal digits.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_price_long = ProtoField.new("Ask Price Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.askpricelong", ftypes.DOUBLE, nil, nil, nil, "The display ask price of the replaced quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_reference_delta_number = ProtoField.new("Ask Reference Delta Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.askreferencedeltanumber", ftypes.UINT32, nil, nil, nil, "The ask reference number delta associated with the replaced quote")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_reference_number_delta = ProtoField.new("Ask Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.askreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The ask reference number delta associated with the new quote")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_size = ProtoField.new("Ask Size", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.asksize", ftypes.UINT16, nil, nil, nil, "The ask contracts of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_size_long = ProtoField.new("Ask Size Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.asksizelong", ftypes.UINT32, nil, nil, nil, "The ask contracts of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.auction_id = ProtoField.new("Auction Id", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.auctionid", ftypes.UINT32, nil, nil, nil, "Uniquely identifies the Auction for the trading day.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.auction_type = ProtoField.new("Auction Type", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.auctiontype", ftypes.STRING, nil, nil, nil, "Type of Auction:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.base_reference_number = ProtoField.new("Base Reference Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.basereferencenumber", ftypes.UINT64)
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid = ProtoField.new("Bid", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bid", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_price = ProtoField.new("Bid Price", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bidprice", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the new quote. NOTE: When converted to a decimal format, this price is in fixed point format with 3 whole number places followed by 2 decimal digits.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_price_long = ProtoField.new("Bid Price Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "The display bid price of the replaced quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_reference_number_delta = ProtoField.new("Bid Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bidreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The bid reference number delta associated with the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_size = ProtoField.new("Bid Size", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bidsize", ftypes.UINT16, nil, nil, nil, "The bid contracts of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_size_long = ProtoField.new("Bid Size Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.bidsizelong", ftypes.UINT32, nil, nil, nil, "The bid contracts of the new quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.buy_sell_indicator = ProtoField.new("Buy Sell Indicator", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.buysellindicator", ftypes.STRING, nil, nil, nil, "The type of non-display order on the book being matched.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cancelled_contracts = ProtoField.new("Cancelled Contracts", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.cancelledcontracts", ftypes.UINT32, nil, nil, nil, "The number of contracts to be removed from the display size of the order as the result of a cancellation.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.change_reason = ProtoField.new("Change Reason", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.changereason", ftypes.STRING)
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cross_number = ProtoField.new("Cross Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.crossnumber", ftypes.UINT32, nil, nil, nil, "Trade Group Id. Ties together all trades of a given atomic transaction in the matching engine.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cross_type = ProtoField.new("Cross Type", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.crosstype", ftypes.STRING, nil, nil, nil, "The BX auction session for which the message is being generated.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the options security in the BX Options Market. The allowable values are:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.customer_firm_indicator = ProtoField.new("Customer Firm Indicator", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.customerfirmindicator", ftypes.STRING, nil, nil, nil, "For Order Exposure (AuctionType=I) only. Indicates the order capacity:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.event_code = ProtoField.new("Event Code", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.executed_contracts = ProtoField.new("Executed Contracts", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.executedcontracts", ftypes.UINT32, nil, nil, nil, "The number of contracts executed.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_date = ProtoField.new("Expiration Date", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.expirationdate", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1- 31)")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month (1-12)")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_direction = ProtoField.new("Imbalance Direction", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.imbalancedirection", ftypes.STRING, nil, nil, nil, "Indicates the market side of the imbalance")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_price = ProtoField.new("Imbalance Price", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.imbalanceprice", ftypes.DOUBLE, nil, nil, nil, "The imbalance price. 0 for Price Improvement (PRISM) Auction")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_volume = ProtoField.new("Imbalance Volume", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.imbalancevolume", ftypes.UINT32, nil, nil, nil, "The imbalance contracts.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.market_side = ProtoField.new("Market Side", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.marketside", ftypes.STRING, nil, nil, nil, "The type of order being added.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.match_number = ProtoField.new("Match Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.matchnumber", ftypes.UINT32, nil, nil, nil, "Execution Id. Identifies the component of an execution. Unique for a given day. The match number is also referenced in the Trade Break Message.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_count = ProtoField.new("Message Count", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_length = ProtoField.new("Message Length", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_type = ProtoField.new("Message Type", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.mpv = ProtoField.new("Mpv", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation for this option. See Notes below for further explanation:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.nanoseconds", ftypes.UINT32, nil, nil, nil, "Nanoseconds portion of timestamp")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.new_reference_number_delta = ProtoField.new("New Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.newreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The new reference number delta associated with the new order.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.open_state = ProtoField.new("Open State", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.openstate", ftypes.STRING, nil, nil, nil, "The allowable values are Yes and No")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_id = ProtoField.new("Option Id", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optionid", ftypes.UINT32, nil, nil, nil, "Option ID assigned daily, valid for trading day.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_type = ProtoField.new("Option Type", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optiontype", ftypes.STRING, nil, nil, nil, "“C” = Call option “P” = Put option")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.options_closing_type = ProtoField.new("Options Closing Type", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optionsclosingtype", ftypes.STRING, nil, nil, nil, "Denotes which System Event is used to trigger the option closing process. “N” = Normal Hours “L” = Late Hours")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.order_reference_number_delta = ProtoField.new("Order Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.orderreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The unique reference number delta assigned to the new order. The order reference number is Increasing, but not necessarily sequential.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_ask_reference_number_delta = ProtoField.new("Original Ask Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.originalaskreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The original ask reference number delta that is replaced")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_bid_reference_number_delta = ProtoField.new("Original Bid Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.originalbidreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The original bid reference number delta that is replaced")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_reference_number_delta = ProtoField.new("Original Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.originalreferencenumberdelta", ftypes.UINT32, nil, nil, nil, "The original reference number delta associated with the order being replaced.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.paired_contracts = ProtoField.new("Paired Contracts", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.pairedcontracts", ftypes.UINT32, nil, nil, nil, "The total number of contracts that are eligible to be matched at the Current Reference Price. 0 for Price Improvement (PRISM) Auction.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.price = ProtoField.new("Price", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.price", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book. NOTE: When converted to a decimal format, this price is in fixed point format with 3 whole number places followed by 2 decimal digits.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.price_long = ProtoField.new("Price Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.pricelong", ftypes.DOUBLE, nil, nil, nil, "The display price of the new order being added to the book.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.printable = ProtoField.new("Printable", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.printable", ftypes.STRING, nil, nil, nil, "Indicates if the execution should be reflected on time and sale displays and volume calculations.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reference_number_delta = ProtoField.new("Reference Number Delta", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.referencenumberdelta", ftypes.UINT32, nil, nil, nil, "The order/quote reference number delta associated with the executed order.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reference_number_deltan = ProtoField.new("Reference Number Deltan", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.referencenumberdeltan", ftypes.UINT32, nil, nil, nil, "The order/quote side reference number delta associated with the cancelled order/quote. n = 0 to (Total Number – 1)")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reserved_3 = ProtoField.new("Reserved 3", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.reserved3", ftypes.BYTES, nil, nil, nil, "Reserved for future use")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.second = ProtoField.new("Second", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.second", ftypes.UINT32, nil, nil, nil, "Number of seconds since midnight")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the security symbol.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.session = ProtoField.new("Session", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.source = ProtoField.new("Source", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.source", ftypes.UINT8, nil, nil, nil, "Identifies the source of the Option, valid for the trading day")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.total_number_of_reference_number_deltas = ProtoField.new("Total Number Of Reference Number Deltas", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.totalnumberofreferencenumberdeltas", ftypes.UINT16, nil, nil, nil, "The number of single side deletes in this block. Max possible value = 360")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.tradable = ProtoField.new("Tradable", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.tradable", ftypes.STRING, nil, nil, nil, "Denotes whether or not this option is tradable at the exchange. The allowable values are:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique symbol assigned to the underlying security within exchange.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.volume = ProtoField.new("Volume", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.volume", ftypes.UINT16, nil, nil, nil, "The total number of contracts of the new order being added to the book.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.volume_long = ProtoField.new("Volume Long", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.volumelong", ftypes.UINT32, nil, nil, nil, "The total number of contracts of the new order being added to the book.")

-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Framing
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message = ProtoField.new("Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_header = ProtoField.new("Message Header", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.packet = ProtoField.new("Packet", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")

-- Nasdaq NtxOptions DepthOfMarket 1.3 Application Messages
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_order_message_long_form = ProtoField.new("Add Order Message Long Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.addordermessagelongform", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted by the BX Option system and was added to the displayable book. The message includes a day-unique Order Reference Number used by BX to track the order.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_order_message_short_form = ProtoField.new("Add Order Message Short Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.addordermessageshortform", ftypes.STRING, nil, nil, nil, "An Add Order Message indicates that a new order has been accepted by the BX Option system and was added to the displayable book. The message includes a day-unique Order Reference Number used by BX to track the order.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_quote_message_long_form = ProtoField.new("Add Quote Message Long Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.addquotemessagelongform", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted by the BX Option system and was added to the displayable book. The message includes a unique")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_quote_message_short_form = ProtoField.new("Add Quote Message Short Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.addquotemessageshortform", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted by the BX Option system and was added to the displayable book. The message includes a unique")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.base_reference_message = ProtoField.new("Base Reference Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.basereferencemessage", ftypes.STRING, nil, nil, nil, "This message indicates the base reference number to which all the order/quote/trade reference number deltas must be added to obtain the absolute order/quote BX reference number.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.block_delete_message = ProtoField.new("Block Delete Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.blockdeletemessage", ftypes.STRING, nil, nil, nil, "This message contains a block of Single Side Deletes. Each reference number inside the block represents an order or a side of a quote that is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.broken_trade_or_order_execution_message = ProtoField.new("Broken Trade Or Order Execution Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.brokentradeororderexecutionmessage", ftypes.STRING, nil, nil, nil, "An Add Quote Message indicates that a new quote has been accepted by the BX Option system and was added to the displayable book. The message includes a unique")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.net_order_imbalance_indicator_message = ProtoField.new("Net Order Imbalance Indicator Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.netorderimbalanceindicatormessage", ftypes.STRING, nil, nil, nil, "BX disseminates NOII data at 5-second intervals in the minutes leading up to the BX Opening Auction events. This message is also used for price improvement (PRISM) auctions.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.non_auction_options_trade_message = ProtoField.new("Non Auction Options Trade Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.nonauctionoptionstrademessage", ftypes.STRING, nil, nil, nil, "This Options Trade Message is designed to provide execution details for normal match events involving non-displayable order types. (Note: There is a separate message for BX Option auction events.)")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_directory_message = ProtoField.new("Option Directory Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optiondirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, BX disseminates options symbol directory messages for all active options symbols in the BX option system.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_open_message = ProtoField.new("Option Open Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optionopenmessage", ftypes.STRING, nil, nil, nil, "BX plans to disseminate the Option Open Message for each option as soon as the opening is completed. Upon receipt of the open state message, firms should be advised that the option denoted in the message is now available for auto execution within the BX Options Market System. Upon receipt of the closed state message, firms should be advised that the option is no longer eligible for auto-execution within the BX Options Market System.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.options_cross_trade_message = ProtoField.new("Options Cross Trade Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.optionscrosstrademessage", ftypes.STRING, nil, nil, nil, "Options Auction Trade message is sent for every option when an auction in that option is completed. The message indicates the bulk volume associated with the auction event.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.order_cancel_message = ProtoField.new("Order Cancel Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.ordercancelmessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order on the book is modified as a result of a partial cancellation.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_delete_message = ProtoField.new("Quote Delete Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.quotedeletemessage", ftypes.STRING, nil, nil, nil, "The message is sent when a single quote is being cancelled. All remaining contracts are no longer accessible so the quote should be removed from the book.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_replace_message_long_form = ProtoField.new("Quote Replace Message Long Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.quotereplacemessagelongform", ftypes.STRING, nil, nil, nil, "This message is sent whenever a quote on the book is replaced. The replaced quote has new sequence numbers on both sides. These new sequence numbers replace the prior sequence numbers on the quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_replace_message_short_form = ProtoField.new("Quote Replace Message Short Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.quotereplacemessageshortform", ftypes.STRING, nil, nil, nil, "This message is sent whenever a quote on the book is replaced. The replaced quote has new sequence numbers on both sides. These new sequence numbers replace the prior sequence numbers on the quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.seconds_message = ProtoField.new("Seconds Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.secondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every second for which at least one BX Depth message is being generated.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_delete_message = ProtoField.new("Single Side Delete Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesidedeletemessage", ftypes.STRING, nil, nil, nil, "The message is sent when an order or a side of a quote is being cancelled. All remaining contracts are no longer accessible so the side should be removed from the book.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_executed_message = ProtoField.new("Single Side Executed Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesideexecutedmessage", ftypes.STRING, nil, nil, nil, "A “Side order” represents an order or one side of a quote.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_order_executed_with_price_message = ProtoField.new("Single Side Order Executed With Price Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesideorderexecutedwithpricemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an incoming Side order is executed against the book in whole or in part at a price different from the initial display price. Since the execution price is different than the display price of the original Add/Replace, BX includes a price field within this execution message. It is possible to receive multiple Single Side Executed and Single Side Executed with Price messages for the same Side order if that Side order is executed in several parts. The multiple Single Side Executed messages on the same Side order are cumulative.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_replace_message_long_form = ProtoField.new("Single Side Replace Message Long Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesidereplacemessagelongform", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or one side of a quote on the book is replaced. The replacement has a new sequence number and replaces the prior sequence number. For bandwidth efficiency reasons, this message can be published in either short or long format.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_replace_message_short_form = ProtoField.new("Single Side Replace Message Short Form", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesidereplacemessageshortform", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or one side of a quote on the book is replaced. The replacement has a new sequence number and replaces the prior sequence number. For bandwidth efficiency reasons, this message can be published in either short or long format.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_update_message = ProtoField.new("Single Side Update Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.singlesideupdatemessage", ftypes.STRING, nil, nil, nil, "This message is sent whenever an order or a side of a quote is being updated for price and (or) contracts. The reference number associated with the order quote is unchanged.")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event. The format is as follows:")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.trading_action_message = ProtoField.new("Trading Action Message", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.tradingactionmessage", ftypes.STRING, nil, nil, nil, "BX uses this administrative message to indicate the current trading status of an index or equity option within the BX Options Market.")

-- Nasdaq NtxOptions DepthOfMarket 1.3 Session Messages
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")

-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Generated Fields
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_index = ProtoField.new("Message Index", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messageindex", ftypes.UINT16)
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.ntxoptions.depthofmarket.itch.v1.3.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "Time of Day", 1 },
  { 3, "DateTime Local", 2 },
  { 4, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format = 3


-----------------------------------------------------------------------
-- Declare Dissection Options
-----------------------------------------------------------------------

local show = {}

-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NtxOptions DepthOfMarket Itch 1.3 Show Options
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_headers then
    show.headers = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_headers
  end
  if show.structs ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_structs then
    show.structs = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_indexes then
    show.indexes = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_sequences then
    show.sequences = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.show_sequences
  end
  if nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format ~= omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.timestamp_format then
    nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.prefs.timestamp_format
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
nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation = {}
nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.flows = {}

-- Conversation key for the current packet (src/dst tuple)
nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.data = function(packet)
  local key = nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.key(packet)
  local data = nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.flows[key]
  if data == nil then
    data = { second = { last = nil, frames = {} } }
    nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.current = nil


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
-- Nasdaq NtxOptions DepthOfMarket Itch 1.3 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Ask: The display ask price of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask = {}

-- Size: Ask
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.size = 4

-- Parse: Ask
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.parse = TvbRange.uint

-- Display: Ask
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.display = function(value)
  return "Ask: "..value
end

-- Translate: Ask
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price: The display ask price of the new quote. NOTE: When converted to a decimal format, this
-- price is in fixed point format with 3 whole number places followed by 2 decimal digits.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price = {}

-- Size: Ask Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.size = 2

-- Parse: Ask Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.parse = TvbRange.uint

-- Display: Ask Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.display = function(value)
  return "Ask Price: "..value
end

-- Translate: Ask Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Long: The display ask price of the replaced quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long = {}

-- Size: Ask Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.size = 4

-- Parse: Ask Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.parse = TvbRange.uint

-- Display: Ask Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Reference Delta Number: The ask reference number delta associated with the replaced quote

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number = {}

-- Size: Ask Reference Delta Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.size = 4

-- Parse: Ask Reference Delta Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.parse = TvbRange.uint

-- Display: Ask Reference Delta Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.display = function(value)
  return "Ask Reference Delta Number: "..value
end

-- Dissect: Ask Reference Delta Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_reference_delta_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Reference Number Delta: The ask reference number delta associated with the new quote

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta = {}

-- Size: Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.size = 4

-- Parse: Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.parse = TvbRange.uint

-- Display: Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.display = function(value)
  return "Ask Reference Number Delta: "..value
end

-- Dissect: Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size: The ask contracts of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size = {}

-- Size: Ask Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.size = 2

-- Parse: Ask Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.parse = TvbRange.uint

-- Display: Ask Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.display = function(value)
  return "Ask Size: "..value
end

-- Dissect: Ask Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: The ask contracts of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long = {}

-- Size: Ask Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.size = 4

-- Parse: Ask Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.parse = TvbRange.uint

-- Display: Ask Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Id: Uniquely identifies the Auction for the trading day.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id = {}

-- Size: Auction Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.size = 4

-- Parse: Auction Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.parse = TvbRange.uint

-- Display: Auction Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.display = function(value)
  return "Auction Id: "..value
end

-- Dissect: Auction Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.auction_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Auction Type: Type of Auction:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type = {}

-- Size: Auction Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.size = 1

-- Parse: Auction Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.parse = TvbRange.string

-- Display: Auction Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.labels = {
  ["O"] = "Auction Type: Opening (O)",
  ["R"] = "Auction Type: Reopening (R)",
  ["I"] = "Auction Type: Exposure (I)",
  ["P"] = "Auction Type: Price Improvement (P)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.labels[value] or "Auction Type: Unknown("..value..")"
end

-- Dissect: Auction Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.auction_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Base Reference Number

nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number = {}

-- Size: Base Reference Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.size = 8

-- Parse: Base Reference Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.parse = TvbRange.uint64

-- Display: Base Reference Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.display = function(value)
  return "Base Reference Number: "..value
end

-- Dissect: Base Reference Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.base_reference_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid: The display bid price of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid = {}

-- Size: Bid
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.size = 4

-- Parse: Bid
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.parse = TvbRange.uint

-- Display: Bid
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.display = function(value)
  return "Bid: "..value
end

-- Translate: Bid
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price: The display bid price of the new quote. NOTE: When converted to a decimal format, this
-- price is in fixed point format with 3 whole number places followed by 2 decimal digits.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price = {}

-- Size: Bid Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.size = 2

-- Parse: Bid Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.parse = TvbRange.uint

-- Display: Bid Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.display = function(value)
  return "Bid Price: "..value
end

-- Translate: Bid Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: The display bid price of the replaced quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long = {}

-- Size: Bid Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.size = 4

-- Parse: Bid Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.parse = TvbRange.uint

-- Display: Bid Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Reference Number Delta: The bid reference number delta associated with the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta = {}

-- Size: Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size = 4

-- Parse: Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.parse = TvbRange.uint

-- Display: Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.display = function(value)
  return "Bid Reference Number Delta: "..value
end

-- Dissect: Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size: The bid contracts of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size = {}

-- Size: Bid Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.size = 2

-- Parse: Bid Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.parse = TvbRange.uint

-- Display: Bid Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.display = function(value)
  return "Bid Size: "..value
end

-- Dissect: Bid Size
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: The bid contracts of the new quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long = {}

-- Size: Bid Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.size = 4

-- Parse: Bid Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Buy Sell Indicator: The type of non-display order on the book being matched.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator = {}

-- Size: Buy Sell Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.size = 1

-- Parse: Buy Sell Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.parse = TvbRange.string

-- Display: Buy Sell Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.labels = {
  ["B"] = "Buy Sell Indicator: Buy (B)",
  ["S"] = "Buy Sell Indicator: Sell (S)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.labels[value] or "Buy Sell Indicator: Unknown("..value..")"
end

-- Dissect: Buy Sell Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.buy_sell_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cancelled Contracts: The number of contracts to be removed from the display size of the order as
-- the result of a cancellation.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts = {}

-- Size: Cancelled Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.size = 4

-- Parse: Cancelled Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.parse = TvbRange.uint

-- Display: Cancelled Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.display = function(value)
  return "Cancelled Contracts: "..value
end

-- Dissect: Cancelled Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cancelled_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Change Reason

nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason = {}

-- Size: Change Reason
nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.size = 1

-- Parse: Change Reason
nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.parse = TvbRange.string

-- Display: Change Reason
nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.labels = {
  ["U"] = "Change Reason: User (U)",
  ["R"] = "Change Reason: Reprice (R)",
  ["S"] = "Change Reason: Suspend (S)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.labels[value] or "Change Reason: Unknown("..value..")"
end

-- Dissect: Change Reason
nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.change_reason, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Number: Trade Group Id. Ties together all trades of a given atomic transaction in the
-- matching engine.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number = {}

-- Size: Cross Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size = 4

-- Parse: Cross Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.parse = TvbRange.uint

-- Display: Cross Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.display = function(value)
  return "Cross Number: "..value
end

-- Dissect: Cross Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cross_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Type: The BX auction session for which the message is being generated.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type = {}

-- Size: Cross Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.size = 1

-- Parse: Cross Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.parse = TvbRange.string

-- Display: Cross Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.labels = {
  ["O"] = "Cross Type: Bx Opening Reopening (O)",
  ["P"] = "Cross Type: Price Improvement PRISM Auction (P)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.labels[value] or "Cross Type: Unknown("..value..")"
end

-- Dissect: Cross Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.cross_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the options security in the BX
-- Options Market. The allowable values are:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state = {}

-- Size: Current Trading State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt (H)",
  ["T"] = "Current Trading State: Trading (T)",
  ["B"] = "Current Trading State: Buy Side Trading Suspended (B)",
  ["S"] = "Current Trading State: Sell Side Trading Suspended (S)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Customer Firm Indicator: For Order Exposure (AuctionType=I) only. Indicates the order capacity:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator = {}

-- Size: Customer Firm Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.size = 1

-- Parse: Customer Firm Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.parse = TvbRange.string

-- Display: Customer Firm Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.labels = {
  ["C"] = "Customer Firm Indicator: Customer (C)",
  ["F"] = "Customer Firm Indicator: Firm Joint (F)",
  ["M"] = "Customer Firm Indicator: On Floor (M)",
  ["P"] = "Customer Firm Indicator: Professional (P)",
  ["B"] = "Customer Firm Indicator: Broker Dealer Non Registered (B)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.labels[value] or "Customer Firm Indicator: Unknown("..value..")"
end

-- Dissect: Customer Firm Indicator
nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.customer_firm_indicator, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code = {}

-- Size: Event Code
nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.size = 1

-- Parse: Event Code
nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Executed Contracts: The number of contracts executed.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts = {}

-- Size: Executed Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.size = 4

-- Parse: Executed Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.parse = TvbRange.uint

-- Display: Executed Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.display = function(value)
  return "Executed Contracts: "..value
end

-- Dissect: Executed Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.executed_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Day of the Month of expiration (1- 31)

nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date = {}

-- Size: Expiration Date
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.size = 1

-- Parse: Expiration Date
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.display = function(value)
  return "Expiration Date: "..value
end

-- Dissect: Expiration Date
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month (1-12)

nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month = {}

-- Size: Expiration Month
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year = {}

-- Size: Expiration Year
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.parse = TvbRange.uint

-- Display: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Direction: Indicates the market side of the imbalance

nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction = {}

-- Size: Imbalance Direction
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.size = 1

-- Parse: Imbalance Direction
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.parse = TvbRange.string

-- Display: Imbalance Direction
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.labels = {
  ["B"] = "Imbalance Direction: Buy (B)",
  ["S"] = "Imbalance Direction: Sell (S)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.labels[value] or "Imbalance Direction: Unknown("..value..")"
end

-- Dissect: Imbalance Direction
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_direction, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Price: The imbalance price. 0 for Price Improvement (PRISM) Auction

nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price = {}

-- Size: Imbalance Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.size = 4

-- Parse: Imbalance Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.parse = TvbRange.uint

-- Display: Imbalance Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.display = function(value)
  return "Imbalance Price: "..value
end

-- Translate: Imbalance Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Imbalance Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Imbalance Volume: The imbalance contracts.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume = {}

-- Size: Imbalance Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.size = 4

-- Parse: Imbalance Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.parse = TvbRange.uint

-- Display: Imbalance Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.display = function(value)
  return "Imbalance Volume: "..value
end

-- Dissect: Imbalance Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.imbalance_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Side: The type of order being added.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side = {}

-- Size: Market Side
nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.size = 1

-- Parse: Market Side
nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.parse = TvbRange.string

-- Display: Market Side
nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.labels = {
  ["B"] = "Market Side: Buy (B)",
  ["S"] = "Market Side: Sell (S)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.labels[value] or "Market Side: Unknown("..value..")"
end

-- Dissect: Market Side
nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.market_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Match Number: Execution Id. Identifies the component of an execution. Unique for a given day. The
-- match number is also referenced in the Trade Break Message.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number = {}

-- Size: Match Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size = 4

-- Parse: Match Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.parse = TvbRange.uint

-- Display: Match Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.display = function(value)
  return "Match Number: "..value
end

-- Dissect: Match Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.match_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count = {}

-- Size: Message Count
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.size = 2

-- Parse: Message Count
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length = {}

-- Size: Message Length
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.size = 2

-- Parse: Message Length
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type = {}

-- Size: Message Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.size = 1

-- Parse: Message Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.labels = {
  ["T"] = "Message Type: Seconds Message (T)",
  ["S"] = "Message Type: System Event Message (S)",
  ["L"] = "Message Type: Base Reference Message (L)",
  ["R"] = "Message Type: Option Directory Message (R)",
  ["H"] = "Message Type: Trading Action Message (H)",
  ["O"] = "Message Type: Option Open Message (O)",
  ["a"] = "Message Type: Add Order Message Short Form (a)",
  ["A"] = "Message Type: Add Order Message Long Form (A)",
  ["j"] = "Message Type: Add Quote Message Short Form (j)",
  ["J"] = "Message Type: Add Quote Message Long Form (J)",
  ["E"] = "Message Type: Single Side Executed Message (E)",
  ["C"] = "Message Type: Single Side Order Executed With Price Message (C)",
  ["X"] = "Message Type: Order Cancel Message (X)",
  ["u"] = "Message Type: Single Side Replace Message Short Form (u)",
  ["U"] = "Message Type: Single Side Replace Message Long Form (U)",
  ["D"] = "Message Type: Single Side Delete Message (D)",
  ["G"] = "Message Type: Single Side Update Message (G)",
  ["k"] = "Message Type: Quote Replace Message Short Form (k)",
  ["K"] = "Message Type: Quote Replace Message Long Form (K)",
  ["Y"] = "Message Type: Quote Delete Message (Y)",
  ["Z"] = "Message Type: Block Delete Message (Z)",
  ["P"] = "Message Type: Non Auction Options Trade Message (P)",
  ["Q"] = "Message Type: Options Cross Trade Message (Q)",
  ["B"] = "Message Type: Broken Trade Or Order Execution Message (B)",
  ["I"] = "Message Type: Net Order Imbalance Indicator Message (I)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation for this option. See Notes below for further explanation:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv = {}

-- Size: Mpv
nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.size = 1

-- Parse: Mpv
nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.labels = {
  ["E"] = "Mpv: Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Pilot (P)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Nanoseconds portion of timestamp

nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- New Reference Number Delta: The new reference number delta associated with the new order.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta = {}

-- Size: New Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.size = 4

-- Parse: New Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.parse = TvbRange.uint

-- Display: New Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.display = function(value)
  return "New Reference Number Delta: "..value
end

-- Dissect: New Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.new_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Open State: The allowable values are Yes and No

nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state = {}

-- Size: Open State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.size = 1

-- Parse: Open State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.parse = TvbRange.string

-- Display: Open State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.labels = {
  ["Y"] = "Open State: Open (Y)",
  ["N"] = "Open State: Closed (N)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.labels[value] or "Open State: Unknown("..value..")"
end

-- Dissect: Open State
nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.open_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Id: Option ID assigned daily, valid for trading day.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id = {}

-- Size: Option Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size = 4

-- Parse: Option Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.parse = TvbRange.uint

-- Display: Option Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.display = function(value)
  return "Option Id: "..value
end

-- Dissect: Option Id
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: “C” = Call option “P” = Put option

nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type = {}

-- Size: Option Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.size = 1

-- Parse: Option Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.labels = {
  ["C"] = "Option Type: Call (C)",
  ["P"] = "Option Type: Put (P)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Options Closing Type: Denotes which System Event is used to trigger the option closing process.
-- “N” = Normal Hours “L” = Late Hours

nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type = {}

-- Size: Options Closing Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.size = 1

-- Parse: Options Closing Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.parse = TvbRange.string

-- Display: Options Closing Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.labels = {
  ["N"] = "Options Closing Type: Normal (N)",
  ["L"] = "Options Closing Type: Late (L)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.labels[value] or "Options Closing Type: Unknown("..value..")"
end

-- Dissect: Options Closing Type
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.options_closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Reference Number Delta: The unique reference number delta assigned to the new order. The
-- order reference number is Increasing, but not necessarily sequential.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta = {}

-- Size: Order Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.size = 4

-- Parse: Order Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.parse = TvbRange.uint

-- Display: Order Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.display = function(value)
  return "Order Reference Number Delta: "..value
end

-- Dissect: Order Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.order_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Ask Reference Number Delta: The original ask reference number delta that is replaced

nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta = {}

-- Size: Original Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.size = 4

-- Parse: Original Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.parse = TvbRange.uint

-- Display: Original Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.display = function(value)
  return "Original Ask Reference Number Delta: "..value
end

-- Dissect: Original Ask Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_ask_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Bid Reference Number Delta: The original bid reference number delta that is replaced

nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta = {}

-- Size: Original Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.size = 4

-- Parse: Original Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.parse = TvbRange.uint

-- Display: Original Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.display = function(value)
  return "Original Bid Reference Number Delta: "..value
end

-- Dissect: Original Bid Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_bid_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Reference Number Delta: The original reference number delta associated with the order
-- being replaced.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta = {}

-- Size: Original Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.size = 4

-- Parse: Original Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.parse = TvbRange.uint

-- Display: Original Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.display = function(value)
  return "Original Reference Number Delta: "..value
end

-- Dissect: Original Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.original_reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Paired Contracts: The total number of contracts that are eligible to be matched at the Current
-- Reference Price. 0 for Price Improvement (PRISM) Auction.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts = {}

-- Size: Paired Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.size = 4

-- Parse: Paired Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.parse = TvbRange.uint

-- Display: Paired Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.display = function(value)
  return "Paired Contracts: "..value
end

-- Dissect: Paired Contracts
nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.paired_contracts, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order being added to the book. NOTE: When converted to a
-- decimal format, this price is in fixed point format with 3 whole number places followed by 2
-- decimal digits.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.price = {}

-- Size: Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.size = 2

-- Parse: Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.parse = TvbRange.uint

-- Display: Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.display = function(value)
  return "Price: "..value
end

-- Translate: Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.translate = function(raw)
  return raw/100
end

-- Dissect: Price
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: The display price of the new order being added to the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long = {}

-- Size: Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size = 4

-- Parse: Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.parse = TvbRange.uint

-- Display: Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.parse(range)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.translate(raw)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Printable: Indicates if the execution should be reflected on time and sale displays and volume
-- calculations.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable = {}

-- Size: Printable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.size = 1

-- Parse: Printable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.parse = TvbRange.string

-- Display: Printable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.labels = {
  ["N"] = "Printable: Non Printable (N)",
  ["Y"] = "Printable: Printable (Y)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.labels[value] or "Printable: Unknown("..value..")"
end

-- Dissect: Printable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.printable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Number Delta: The order/quote reference number delta associated with the executed
-- order.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta = {}

-- Size: Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size = 4

-- Parse: Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.parse = TvbRange.uint

-- Display: Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.display = function(value)
  return "Reference Number Delta: "..value
end

-- Dissect: Reference Number Delta
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reference_number_delta, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reference Number Deltan: The order/quote side reference number delta associated with the
-- cancelled order/quote. n = 0 to (Total Number – 1)

nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan = {}

-- Size: Reference Number Deltan
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.size = 4

-- Parse: Reference Number Deltan
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.parse = TvbRange.uint

-- Display: Reference Number Deltan
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.display = function(value)
  return "Reference Number Deltan: "..value
end

-- Dissect: Reference Number Deltan
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reference_number_deltan, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reserved 3: Reserved for future use

nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3 = {}

-- Size: Reserved 3
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.size = 3

-- Parse: Reserved 3
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.parse = TvbRange.bytes

-- Display: Reserved 3
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.display = function(value)
  return "Reserved 3: "..value
end

-- Dissect: Reserved 3
nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.parse(range):tohex(false, " ")
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.reserved_3, range, range:raw(), display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Number of seconds since midnight

nasdaq_ntxoptions_depthofmarket_itch_v1_3.second = {}

-- Size: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.size = 4

-- Parse: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.parse = TvbRange.uint

-- Store: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.current = nil

-- Generated: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.generated = function(value, range, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.display(value)
  local second = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.second, range, value, display)
  tree.set_generated(second)
end

-- Display: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.display = function(value)
  return "Second: "..value
end

-- Dissect: Second
nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.second, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the security symbol.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol = {}

-- Size: Security Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.size = 6

-- Display: Security Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number = {}

-- Size: Sequence Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_ntxoptions_depthofmarket_itch_v1_3.session = {}

-- Size: Session
nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.size = 10

-- Display: Session
nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.size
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

  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Source: Identifies the source of the Option, valid for the trading day

nasdaq_ntxoptions_depthofmarket_itch_v1_3.source = {}

-- Size: Source
nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.size = 1

-- Parse: Source
nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.parse = TvbRange.uint

-- Display: Source
nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.display = function(value)
  return "Source: "..value
end

-- Dissect: Source
nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.source, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Total Number Of Reference Number Deltas: The number of single side deletes in this block. Max
-- possible value = 360

nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas = {}

-- Size: Total Number Of Reference Number Deltas
nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.size = 2

-- Parse: Total Number Of Reference Number Deltas
nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.parse = TvbRange.uint

-- Display: Total Number Of Reference Number Deltas
nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.display = function(value)
  return "Total Number Of Reference Number Deltas: "..value
end

-- Dissect: Total Number Of Reference Number Deltas
nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.total_number_of_reference_number_deltas, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Denotes whether or not this option is tradable at the exchange. The allowable values
-- are:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable = {}

-- Size: Tradable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.size = 1

-- Parse: Tradable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.labels = {
  ["N"] = "Tradable: Not Tradable (N)",
  ["Y"] = "Tradable: Is Tradable (Y)",
}

nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.display = function(value)
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique symbol assigned to the underlying security within exchange.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: The total number of contracts of the new order being added to the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume = {}

-- Size: Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.size = 2

-- Parse: Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Long: The total number of contracts of the new order being added to the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long = {}

-- Size: Volume Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size = 4

-- Parse: Volume Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.parse = TvbRange.uint

-- Display: Volume Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.display = function(value)
  return "Volume Long: "..value
end

-- Dissect: Volume Long
nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.parse(range)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.volume_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp = {}

-- Translate: Timestamp
nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.display = function(nanoseconds, stored_second, packet)
  -- Raw display mode
  if nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format == 0 then
    return "Timestamp: "..(stored_second * 1000000000 + nanoseconds)
  end

  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      local format = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", fraction)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.translate(nanoseconds, stored_second)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.timestamp, range, value, display)

  nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.generated(stored_second, range, packet, parent)

  display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect = function(buffer, offset, packet, parent)
  if nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp_format ~= 0 then
    local stored_second = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.current

    if stored_second ~= nil then
      return nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxOptions DepthOfMarket Itch 1.3
-----------------------------------------------------------------------

-- ***********************************************************************
-- Net Order Imbalance Indicator Message: BX disseminates NOII data at 5-second intervals in the
-- minutes leading up to the BX Opening Auction events. This message is also used for price
-- improvement (PRISM) auctions.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message = {}

-- Size: Net Order Imbalance Indicator Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.size

-- Display: Net Order Imbalance Indicator Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Net Order Imbalance Indicator Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Auction Id: Integer
  index, auction_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_id.dissect(buffer, index, packet, parent)

  -- Auction Type: Alpha
  index, auction_type = nasdaq_ntxoptions_depthofmarket_itch_v1_3.auction_type.dissect(buffer, index, packet, parent)

  -- Paired Contracts: Integer
  index, paired_contracts = nasdaq_ntxoptions_depthofmarket_itch_v1_3.paired_contracts.dissect(buffer, index, packet, parent)

  -- Imbalance Direction: Alpha
  index, imbalance_direction = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_direction.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Imbalance Price: Integer
  index, imbalance_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_price.dissect(buffer, index, packet, parent)

  -- Imbalance Volume: Integer
  index, imbalance_volume = nasdaq_ntxoptions_depthofmarket_itch_v1_3.imbalance_volume.dissect(buffer, index, packet, parent)

  -- Customer Firm Indicator: Alpha
  index, customer_firm_indicator = nasdaq_ntxoptions_depthofmarket_itch_v1_3.customer_firm_indicator.dissect(buffer, index, packet, parent)

  -- Reserved 3: N/A
  index, reserved_3 = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reserved_3.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Net Order Imbalance Indicator Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.net_order_imbalance_indicator_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Broken Trade Or Order Execution Message: An Add Quote Message indicates that a new quote has been
-- accepted by the BX Option system and was added to the displayable book. The message includes a
-- unique

nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message = {}

-- Size: Broken Trade Or Order Execution Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size

-- Display: Broken Trade Or Order Execution Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Or Order Execution Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Or Order Execution Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.broken_trade_or_order_execution_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Options Cross Trade Message: Options Auction Trade message is sent for every option when an
-- auction in that option is completed. The message indicates the bulk volume associated with the
-- auction event.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message = {}

-- Size: Options Cross Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Options Cross Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Options Cross Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect(buffer, index, packet, parent)

  -- Cross Type: Alpha
  index, cross_type = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_type.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Options Cross Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.options_cross_trade_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Non Auction Options Trade Message: This Options Trade Message is designed to provide execution
-- details for normal match events involving non-displayable order types. (Note: There is a separate
-- message for BX Option auction events.)

nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message = {}

-- Size: Non Auction Options Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Non Auction Options Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Non Auction Options Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Buy Sell Indicator: Alpha
  index, buy_sell_indicator = nasdaq_ntxoptions_depthofmarket_itch_v1_3.buy_sell_indicator.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Non Auction Options Trade Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.non_auction_options_trade_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Block Delete Message: This message contains a block of Single Side Deletes. Each reference number
-- inside the block represents an order or a side of a quote that is being cancelled. All remaining
-- contracts are no longer accessible so the side should be removed from the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message = {}

-- Size: Block Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.size

-- Display: Block Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Block Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Total Number Of Reference Number Deltas: Integer
  index, total_number_of_reference_number_deltas = nasdaq_ntxoptions_depthofmarket_itch_v1_3.total_number_of_reference_number_deltas.dissect(buffer, index, packet, parent)

  -- Reference Number Deltan: Integer
  index, reference_number_deltan = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_deltan.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Block Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.block_delete_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Delete Message: The message is sent when a single quote is being cancelled. All remaining
-- contracts are no longer accessible so the quote should be removed from the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message = {}

-- Size: Quote Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.size

-- Display: Quote Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Bid Reference Number Delta: Integer
  index, bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Ask Reference Number Delta: Integer
  index, ask_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_delete_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Replace Message Long Form: This message is sent whenever a quote on the book is replaced.
-- The replaced quote has new sequence numbers on both sides. These new sequence numbers replace the
-- prior sequence numbers on the quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form = {}

-- Size: Quote Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.size

-- Display: Quote Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Original Bid Reference Number Delta: Integer
  index, original_bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Bid Reference Number Delta: Integer
  index, bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Original Ask Reference Number Delta: Integer
  index, original_ask_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Ask Reference Delta Number: Integer
  index, ask_reference_delta_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Integer
  index, bid_price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Integer
  index, ask_price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_replace_message_long_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Quote Replace Message Short Form: This message is sent whenever a quote on the book is replaced.
-- The replaced quote has new sequence numbers on both sides. These new sequence numbers replace the
-- prior sequence numbers on the quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form = {}

-- Size: Quote Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.size

-- Display: Quote Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Quote Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Original Bid Reference Number Delta: Integer
  index, original_bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Bid Reference Number Delta: Integer
  index, bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Original Ask Reference Number Delta: Integer
  index, original_ask_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_ask_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Ask Reference Delta Number: Integer
  index, ask_reference_delta_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_delta_number.dissect(buffer, index, packet, parent)

  -- Bid Price: Integer
  index, bid_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Integer
  index, ask_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Quote Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.quote_replace_message_short_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Update Message: This message is sent whenever an order or a side of a quote is being
-- updated for price and (or) contracts. The reference number associated with the order quote is
-- unchanged.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message = {}

-- Size: Single Side Update Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Single Side Update Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Update Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Reference Number Delta: Integer
  index, reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.dissect(buffer, index, packet, parent)

  -- Change Reason: Alpha
  index, change_reason = nasdaq_ntxoptions_depthofmarket_itch_v1_3.change_reason.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Update Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_update_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Delete Message: The message is sent when an order or a side of a quote is being
-- cancelled. All remaining contracts are no longer accessible so the side should be removed from
-- the book.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message = {}

-- Size: Single Side Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size

-- Display: Single Side Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Reference Number Delta: Integer
  index, reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Delete Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_delete_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Message Long Form: This message is sent whenever an order or one side of a
-- quote on the book is replaced. The replacement has a new sequence number and replaces the prior
-- sequence number. For bandwidth efficiency reasons, this message can be published in either short
-- or long format.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form = {}

-- Size: Single Side Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Single Side Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Original Reference Number Delta: Integer
  index, original_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.dissect(buffer, index, packet, parent)

  -- New Reference Number Delta: Integer
  index, new_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Replace Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_replace_message_long_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Replace Message Short Form: This message is sent whenever an order or one side of a
-- quote on the book is replaced. The replacement has a new sequence number and replaces the prior
-- sequence number. For bandwidth efficiency reasons, this message can be published in either short
-- or long format.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form = {}

-- Size: Single Side Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.size

-- Display: Single Side Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Original Reference Number Delta: Integer
  index, original_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.original_reference_number_delta.dissect(buffer, index, packet, parent)

  -- New Reference Number Delta: Integer
  index, new_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.new_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Replace Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_replace_message_short_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Cancel Message: This message is sent whenever an order on the book is modified as a result
-- of a partial cancellation.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message = {}

-- Size: Order Cancel Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.size

-- Display: Order Cancel Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Cancel Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number Delta: Integer
  index, order_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Cancelled Contracts: Integer
  index, cancelled_contracts = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cancelled_contracts.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Cancel Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.order_cancel_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Order Executed With Price Message: This message is sent whenever an incoming Side
-- order is executed against the book in whole or in part at a price different from the initial
-- display price. Since the execution price is different than the display price of the original
-- Add/Replace, BX includes a price field within this execution message. It is possible to receive
-- multiple Single Side Executed and Single Side Executed with Price messages for the same Side
-- order if that Side order is executed in several parts. The multiple Single Side Executed messages
-- on the same Side order are cumulative.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message = {}

-- Size: Single Side Order Executed With Price Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Single Side Order Executed With Price Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Order Executed With Price Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Reference Number Delta: Integer
  index, reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect(buffer, index, packet, parent)

  -- Printable: Alpha
  index, printable = nasdaq_ntxoptions_depthofmarket_itch_v1_3.printable.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Order Executed With Price Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_order_executed_with_price_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Single Side Executed Message: A “Side order” represents an order or one side of a quote.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message = {}

-- Size: Single Side Executed Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.size

-- Display: Single Side Executed Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Single Side Executed Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Reference Number Delta: Integer
  index, reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.reference_number_delta.dissect(buffer, index, packet, parent)

  -- Executed Contracts: Integer
  index, executed_contracts = nasdaq_ntxoptions_depthofmarket_itch_v1_3.executed_contracts.dissect(buffer, index, packet, parent)

  -- Cross Number: Integer
  index, cross_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.cross_number.dissect(buffer, index, packet, parent)

  -- Match Number: Integer
  index, match_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.match_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Single Side Executed Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.single_side_executed_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Message Long Form: An Add Quote Message indicates that a new quote has been accepted by
-- the BX Option system and was added to the displayable book. The message includes a unique

nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form = {}

-- Size: Add Quote Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.size

-- Display: Add Quote Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Bid Reference Number Delta: Integer
  index, bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Ask Reference Number Delta: Integer
  index, ask_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Bid: Integer
  index, bid = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size_long.dissect(buffer, index, packet, parent)

  -- Ask: Integer
  index, ask = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_quote_message_long_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Quote Message Short Form: An Add Quote Message indicates that a new quote has been accepted
-- by the BX Option system and was added to the displayable book. The message includes a unique

nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form = {}

-- Size: Add Quote Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.size

-- Display: Add Quote Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Quote Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Bid Reference Number Delta: Integer
  index, bid_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Ask Reference Number Delta: Integer
  index, ask_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Bid Price: Integer
  index, bid_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_price.dissect(buffer, index, packet, parent)

  -- Bid Size: Integer
  index, bid_size = nasdaq_ntxoptions_depthofmarket_itch_v1_3.bid_size.dissect(buffer, index, packet, parent)

  -- Ask Price: Integer
  index, ask_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_price.dissect(buffer, index, packet, parent)

  -- Ask Size: Integer
  index, ask_size = nasdaq_ntxoptions_depthofmarket_itch_v1_3.ask_size.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Quote Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_quote_message_short_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message Long Form: An Add Order Message indicates that a new order has been accepted by
-- the BX Option system and was added to the displayable book. The message includes a day-unique
-- Order Reference Number used by BX to track the order.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form = {}

-- Size: Add Order Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.size

-- Display: Add Order Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number Delta: Integer
  index, order_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Market Side: Alpha
  index, market_side = nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price_long.dissect(buffer, index, packet, parent)

  -- Volume Long: Integer
  index, volume_long = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message Long Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_order_message_long_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order Message Short Form: An Add Order Message indicates that a new order has been accepted
-- by the BX Option system and was added to the displayable book. The message includes a day-unique
-- Order Reference Number used by BX to track the order.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form = {}

-- Size: Add Order Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.size

-- Display: Add Order Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Order Reference Number Delta: Integer
  index, order_reference_number_delta = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_reference_number_delta.dissect(buffer, index, packet, parent)

  -- Market Side: Alpha
  index, market_side = nasdaq_ntxoptions_depthofmarket_itch_v1_3.market_side.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Price: Integer
  index, price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.price.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_ntxoptions_depthofmarket_itch_v1_3.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Message Short Form
nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.add_order_message_short_form, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Open Message: BX plans to disseminate the Option Open Message for each option as soon as
-- the opening is completed. Upon receipt of the open state message, firms should be advised that
-- the option denoted in the message is now available for auto execution within the BX Options
-- Market System. Upon receipt of the closed state message, firms should be advised that the option
-- is no longer eligible for auto-execution within the BX Options Market System.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message = {}

-- Size: Option Open Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.size

-- Display: Option Open Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Open Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Open State: Alphabetic
  index, open_state = nasdaq_ntxoptions_depthofmarket_itch_v1_3.open_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Open Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_open_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: BX uses this administrative message to indicate the current trading
-- status of an index or equity option within the BX Options Market.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message = {}

-- Size: Trading Action Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.size

-- Display: Trading Action Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alphabetic
  index, current_trading_state = nasdaq_ntxoptions_depthofmarket_itch_v1_3.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.trading_action_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Option Directory Message: At the start of each trading day, BX disseminates options symbol
-- directory messages for all active options symbols in the BX option system.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message = {}

-- Size: Option Directory Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.size

-- Display: Option Directory Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Option Directory Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Option Id: Integer
  index, option_id = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_depthofmarket_itch_v1_3.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Date: Integer
  index, expiration_date = nasdaq_ntxoptions_depthofmarket_itch_v1_3.expiration_date.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_ntxoptions_depthofmarket_itch_v1_3.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_type.dissect(buffer, index, packet, parent)

  -- Source: Integer
  index, source = nasdaq_ntxoptions_depthofmarket_itch_v1_3.source.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_ntxoptions_depthofmarket_itch_v1_3.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Options Closing Type: Alphabetic
  index, options_closing_type = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_ntxoptions_depthofmarket_itch_v1_3.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_ntxoptions_depthofmarket_itch_v1_3.mpv.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Option Directory Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.option_directory_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Base Reference Message: This message indicates the base reference number to which all the
-- order/quote/trade reference number deltas must be added to obtain the absolute order/quote BX
-- reference number.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message = {}

-- Size: Base Reference Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.size

-- Display: Base Reference Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Base Reference Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Base Reference Number: Long Integer
  index, base_reference_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Base Reference Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.base_reference_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event. The format is as follows:

nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message = {}

-- Size: System Event Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.nanoseconds.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.size

-- Display: System Event Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Integer
  index, nanoseconds = nasdaq_ntxoptions_depthofmarket_itch_v1_3.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_ntxoptions_depthofmarket_itch_v1_3.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: This message is sent every second for which at least one BX Depth message is
-- being generated.

nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message = {}

-- Size: Seconds Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.size

-- Display: Seconds Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Integer
  index, second = nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.current = second

  if not packet.visited then
    nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.seconds_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Payload: Branch

nasdaq_ntxoptions_depthofmarket_itch_v1_3.payload = {}

-- Dispatch: Payload
nasdaq_ntxoptions_depthofmarket_itch_v1_3.payload.dispatch = {
  ["T"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.seconds_message.dissect,
  ["S"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.system_event_message.dissect,
  ["L"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.base_reference_message.dissect,
  ["R"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_directory_message.dissect,
  ["H"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.trading_action_message.dissect,
  ["O"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.option_open_message.dissect,
  ["a"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_short_form.dissect,
  ["A"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_order_message_long_form.dissect,
  ["j"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_short_form.dissect,
  ["J"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.add_quote_message_long_form.dissect,
  ["E"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_executed_message.dissect,
  ["C"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_order_executed_with_price_message.dissect,
  ["X"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.order_cancel_message.dissect,
  ["u"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_short_form.dissect,
  ["U"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_replace_message_long_form.dissect,
  ["D"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_delete_message.dissect,
  ["G"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.single_side_update_message.dissect,
  ["k"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_short_form.dissect,
  ["K"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_replace_message_long_form.dissect,
  ["Y"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.quote_delete_message.dissect,
  ["Z"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.block_delete_message.dissect,
  ["P"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.non_auction_options_trade_message.dissect,
  ["Q"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.options_cross_trade_message.dissect,
  ["B"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.broken_trade_or_order_execution_message.dissect,
  ["I"] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.net_order_imbalance_indicator_message.dissect,
}

-- Dissect: Payload
nasdaq_ntxoptions_depthofmarket_itch_v1_3.payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_ntxoptions_depthofmarket_itch_v1_3.payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header = {}

-- Size: Message Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.size

-- Display: Message Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 25 values
  index, message_type = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_ntxoptions_depthofmarket_itch_v1_3.message = {}

-- Read runtime size of: Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message_sequence_number, UInt64.new(nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Payload: Runtime Type with 25 branches
  index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.message, buffer(offset, 0))
    local current = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_ntxoptions_depthofmarket_itch_v1_3.end_of_session = {}

-- Display: End Of Session
nasdaq_ntxoptions_depthofmarket_itch_v1_3.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_ntxoptions_depthofmarket_itch_v1_3.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_ntxoptions_depthofmarket_itch_v1_3.heartbeat = {}

-- Display: Heartbeat
nasdaq_ntxoptions_depthofmarket_itch_v1_3.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_ntxoptions_depthofmarket_itch_v1_3.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_ntxoptions_depthofmarket_itch_v1_3.messages = {}

-- Dispatch: Messages
nasdaq_ntxoptions_depthofmarket_itch_v1_3.messages.dispatch = {
  [0] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.heartbeat.dissect,
  [65535] = nasdaq_ntxoptions_depthofmarket_itch_v1_3.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_ntxoptions_depthofmarket_itch_v1_3.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_ntxoptions_depthofmarket_itch_v1_3.messages.dispatch[message_count]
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
    offset = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header = {}

-- Size: Packet Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.size =
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.size + 
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.size

-- Display: Packet Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_ntxoptions_depthofmarket_itch_v1_3.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_ntxoptions_depthofmarket_itch_v1_3.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_ntxoptions_depthofmarket_itch_v1_3.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet = {}

-- Verify required size of Udp packet
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.size
end

-- Dissect Packet
nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.data(packet)
  if not packet.visited then
    data.second.frames[packet.number] = data.second.last
  end
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.current = data.second.frames[packet.number]
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.current = data

  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_ntxoptions_depthofmarket_itch_v1_3.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end


-----------------------------------------------------------------------
-- Protocol Dissector and Components
-----------------------------------------------------------------------

-- Initialize Dissector
function omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.init()
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.second.current = nil
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.current = nil
  nasdaq_ntxoptions_depthofmarket_itch_v1_3.conversation.flows = {}
end

-- Dissector for Nasdaq NtxOptions DepthOfMarket Itch 1.3
function omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.name

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3, buffer(), omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.description, "("..buffer:len().." Bytes)")
  return nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxOptions DepthOfMarket Itch 1.3 (Udp)
local function omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_depthofmarket_itch_v1_3.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3
  omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3.dissector(buffer, packet, parent)

  return true
end

-- Register Heuristic for Nasdaq NtxOptions DepthOfMarket Itch 1.3
omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3:register_heuristic("udp", omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3_udp_heuristic)

-- Register Nasdaq NtxOptions DepthOfMarket Itch 1.3 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_ntxoptions_depthofmarket_itch_v1_3)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 1.3
--   Date: Thursday, November 2, 2017
--   Specification: BXOptions_DepthofMarket.pdf
--   Specification: BXOptions_DepthofMarket (alt).pdf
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
