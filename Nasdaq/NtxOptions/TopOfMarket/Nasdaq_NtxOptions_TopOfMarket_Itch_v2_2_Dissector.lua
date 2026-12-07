-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Protocol
local omi_nasdaq_ntxoptions_topofmarket_itch_v2_2 = Proto("Omi.Nasdaq.NtxOptions.TopOfMarket.Itch.v2.2", "Nasdaq NtxOptions TopOfMarket Itch 2.2")

-- Protocol table
local nasdaq_ntxoptions_topofmarket_itch_v2_2 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Fields
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.ntxoptions.topofmarket.itch.v2.2.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_cust_size_long = ProtoField.new("Ask Cust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askcustsizelong", ftypes.UINT32, nil, nil, nil, "Customer quantity on the ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_cust_size_short = ProtoField.new("Ask Cust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askcustsizeshort", ftypes.UINT16, nil, nil, nil, "Customer quantity on the ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_market_order_size_long = ProtoField.new("Ask Market Order Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askmarketordersizelong", ftypes.UINT32, nil, nil, nil, "Number of market order contracts on the ask side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_market_order_size_short = ProtoField.new("Ask Market Order Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askmarketordersizeshort", ftypes.UINT16, nil, nil, nil, "Number of market order contracts on the ask side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_price_long = ProtoField.new("Ask Price Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askpricelong", ftypes.DOUBLE, nil, nil, nil, "Best ask price in fixed point format with 6 whole number places followed by 4 decimal digits")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_price_short = ProtoField.new("Ask Price Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askpriceshort", ftypes.DOUBLE, nil, nil, nil, "Best ask price in fixed point format with 3 whole number places followed by 2 decimal digits")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_procust_size_long = ProtoField.new("Ask ProCust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askprocustsizelong", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_procust_size_short = ProtoField.new("Ask ProCust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.askprocustsizeshort", ftypes.UINT16, nil, nil, nil, "Customer professional quantity on the ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_size_long = ProtoField.new("Ask Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.asksizelong", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the ask side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_size_short = ProtoField.new("Ask Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.asksizeshort", ftypes.UINT16, nil, nil, nil, "Aggregated number of contracts on the ask side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_cust_size_long = ProtoField.new("Bid Cust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidcustsizelong", ftypes.UINT32, nil, nil, nil, "Customer quantity on the bid side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_cust_size_short = ProtoField.new("Bid Cust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidcustsizeshort", ftypes.UINT16, nil, nil, nil, "Customer quantity on the bid side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_market_order_size_long = ProtoField.new("Bid Market Order Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidmarketordersizelong", ftypes.UINT32, nil, nil, nil, "Number of market order contracts on the bid side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_market_order_size_short = ProtoField.new("Bid Market Order Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidmarketordersizeshort", ftypes.UINT16, nil, nil, nil, "Number of market order contracts on the bid side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_price_long = ProtoField.new("Bid Price Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidpricelong", ftypes.DOUBLE, nil, nil, nil, "Best bid price in fixed point format with 6 whole number places followed by 4 decimal digits")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_price_short = ProtoField.new("Bid Price Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidpriceshort", ftypes.DOUBLE, nil, nil, nil, "Best bid price in fixed point format with 3 whole number places followed by 2 decimal digits")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_procust_size_long = ProtoField.new("Bid ProCust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidprocustsizelong", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_procust_size_short = ProtoField.new("Bid ProCust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidprocustsizeshort", ftypes.UINT16, nil, nil, nil, "Customer professional quantity on the bid side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_size_long = ProtoField.new("Bid Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidsizelong", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_size_short = ProtoField.new("Bid Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bidsizeshort", ftypes.UINT16, nil, nil, nil, "Aggregated number of contracts on the bid side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.closing_type = ProtoField.new("Closing Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.closingtype", ftypes.STRING, nil, nil, nil, "Denotes which System Event is used to determine when trading ceases in this symbol.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cross_id = ProtoField.new("Cross Id", "nasdaq.ntxoptions.topofmarket.itch.v2.2.crossid", ftypes.UINT32, nil, nil, nil, "The unique identifier assigned by the system to the execution.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.current_trading_state = ProtoField.new("Current Trading State", "nasdaq.ntxoptions.topofmarket.itch.v2.2.currenttradingstate", ftypes.STRING, nil, nil, nil, "Reflects the current trading state for the options security in the options market.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cust_size_long = ProtoField.new("Cust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.custsizelong", ftypes.UINT32, nil, nil, nil, "Customer quantity on the bid or ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cust_size_short = ProtoField.new("Cust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.custsizeshort", ftypes.UINT16, nil, nil, nil, "Customer quantity on the bid or ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.ntxoptions.topofmarket.itch.v2.2.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_replay_sequence_number = ProtoField.new("End Of Replay Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.endofreplaysequencenumber", ftypes.STRING, nil, nil, nil, "Sequence number once the replay is complete.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.event_code = ProtoField.new("Event Code", "nasdaq.ntxoptions.topofmarket.itch.v2.2.eventcode", ftypes.STRING, nil, nil, nil, "Refer to System Event Codes below")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_date = ProtoField.new("Expiration Date", "nasdaq.ntxoptions.topofmarket.itch.v2.2.expirationdate", ftypes.UINT8, nil, nil, nil, "Day of the Month of expiration (1-31)")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_month = ProtoField.new("Expiration Month", "nasdaq.ntxoptions.topofmarket.itch.v2.2.expirationmonth", ftypes.UINT8, nil, nil, nil, "Expiration Month of the option (1-12)")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_year = ProtoField.new("Expiration Year", "nasdaq.ntxoptions.topofmarket.itch.v2.2.expirationyear", ftypes.UINT8, nil, nil, nil, "Last two digits of the year of the option expiration")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.explicit_strike_price = ProtoField.new("Explicit Strike Price", "nasdaq.ntxoptions.topofmarket.itch.v2.2.explicitstrikeprice", ftypes.DOUBLE, nil, nil, nil, "Explicit strike price. Refer to Data Types for field processing notes.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.ntxoptions.topofmarket.itch.v2.2.financialproduct", ftypes.UINT16, nil, nil, nil, "Financial product type.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.instrument_id = ProtoField.new("Instrument Id", "nasdaq.ntxoptions.topofmarket.itch.v2.2.instrumentid", ftypes.UINT32, nil, nil, nil, "Integer ID of the option, as defined in the Options Directory Message.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.instrument_long_name = ProtoField.new("Instrument Long Name", "nasdaq.ntxoptions.topofmarket.itch.v2.2.instrumentlongname", ftypes.STRING, nil, nil, nil, "Long name of the instrument.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.isin = ProtoField.new("Isin", "nasdaq.ntxoptions.topofmarket.itch.v2.2.isin", ftypes.STRING, nil, nil, nil, "International Securities Identification Number.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_order_size_long = ProtoField.new("Market Order Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.marketordersizelong", ftypes.UINT32, nil, nil, nil, "Number of market order contracts on the bid or ask side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_order_size_short = ProtoField.new("Market Order Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.marketordersizeshort", ftypes.UINT16, nil, nil, nil, "Number of market order contracts on the bid or ask side")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_segment_id = ProtoField.new("Market Segment Id", "nasdaq.ntxoptions.topofmarket.itch.v2.2.marketsegmentid", ftypes.STRING, nil, nil, nil, "Market segment identifier.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_count = ProtoField.new("Message Count", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messagecount", ftypes.UINT16, nil, nil, nil, "Number of messages to follow this header")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_length = ProtoField.new("Message Length", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messagelength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_type = ProtoField.new("Message Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messagetype", ftypes.STRING, nil, nil, nil, "Code identifying this message type")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.mic = ProtoField.new("Mic", "nasdaq.ntxoptions.topofmarket.itch.v2.2.mic", ftypes.STRING, nil, nil, nil, "Market Identifier Code.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.mpv = ProtoField.new("Mpv", "nasdaq.ntxoptions.topofmarket.itch.v2.2.mpv", ftypes.STRING, nil, nil, nil, "Minimum Price Variation for this option.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.option_type = ProtoField.new("Option Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.optiontype", ftypes.STRING, nil, nil, nil, "\"C\" = Call option, \"P\" = Put option, \"N\" = Not Applicable")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_cross_id = ProtoField.new("Original Cross Id", "nasdaq.ntxoptions.topofmarket.itch.v2.2.originalcrossid", ftypes.UINT32, nil, nil, nil, "The Cross ID of the original trade that is being broken.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_price = ProtoField.new("Original Price", "nasdaq.ntxoptions.topofmarket.itch.v2.2.originalprice", ftypes.DOUBLE, nil, nil, nil, "The price of the original trade that is being broken.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_volume = ProtoField.new("Original Volume", "nasdaq.ntxoptions.topofmarket.itch.v2.2.originalvolume", ftypes.UINT32, nil, nil, nil, "The number of contracts of the original trade that is being broken.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.ntxoptions.topofmarket.itch.v2.2.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.password = ProtoField.new("Password", "nasdaq.ntxoptions.topofmarket.itch.v2.2.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_long = ProtoField.new("Price Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.pricelong", ftypes.DOUBLE, nil, nil, nil, "Best bid or ask price in fixed point format with 6 whole number places followed by 4 decimal digits, the side determined by Message Type.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_notation = ProtoField.new("Price Notation", "nasdaq.ntxoptions.topofmarket.itch.v2.2.pricenotation", ftypes.STRING, nil, nil, nil, "Price notation for the instrument.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_short = ProtoField.new("Price Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.priceshort", ftypes.DOUBLE, nil, nil, nil, "Best bid or Ask price in fixed point format with 3 whole number places followed by 2 decimal digits")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.procust_size_long = ProtoField.new("ProCust Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.procustsizelong", ftypes.UINT32, nil, nil, nil, "Customer professional quantity on the bid or ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.procust_size_short = ProtoField.new("ProCust Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.procustsizeshort", ftypes.UINT16, nil, nil, nil, "Customer professional quantity on the bid or ask side.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.quote_condition = ProtoField.new("Quote Condition", "nasdaq.ntxoptions.topofmarket.itch.v2.2.quotecondition", ftypes.STRING)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.ntxoptions.topofmarket.itch.v2.2.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.ntxoptions.topofmarket.itch.v2.2.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.security_symbol = ProtoField.new("Security Symbol", "nasdaq.ntxoptions.topofmarket.itch.v2.2.securitysymbol", ftypes.STRING, nil, nil, nil, "Denotes the option root symbol (security symbol)")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sequencenumber", ftypes.UINT64, nil, nil, nil, "Sequence number of the first message to follow this header")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.session = ProtoField.new("Session", "nasdaq.ntxoptions.topofmarket.itch.v2.2.session", ftypes.STRING, nil, nil, nil, "Identity of the multicast session")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.size_long = ProtoField.new("Size Long", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sizelong", ftypes.UINT32, nil, nil, nil, "Aggregated number of contracts on the bid or ask side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.size_short = ProtoField.new("Size Short", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sizeshort", ftypes.UINT16, nil, nil, nil, "Aggregated number of contracts on the bid or ask side being displayed in the options market at the current time.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tick_size_table_id = ProtoField.new("Tick Size Table Id", "nasdaq.ntxoptions.topofmarket.itch.v2.2.ticksizetableid", ftypes.UINT16, nil, nil, nil, "Tick Size Table ID for the instrument.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.ntxoptions.topofmarket.itch.v2.2.timestamp", ftypes.UINT64, nil, nil, nil, "Nanoseconds since midnight.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tracking_number = ProtoField.new("Tracking Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.trackingnumber", ftypes.UINT16, nil, nil, nil, "Internal system tracking number")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tradable = ProtoField.new("Tradable", "nasdaq.ntxoptions.topofmarket.itch.v2.2.tradable", ftypes.STRING, nil, nil, nil, "Denotes whether or not this option is tradable at the exchange.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trade_condition = ProtoField.new("Trade Condition", "nasdaq.ntxoptions.topofmarket.itch.v2.2.tradecondition", ftypes.STRING, nil, nil, nil, "Trade condition of the execution.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.ntxoptions.topofmarket.itch.v2.2.tradingcurrency", ftypes.STRING, nil, nil, nil, "Trading currency for the instrument.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.underlying_symbol = ProtoField.new("Underlying Symbol", "nasdaq.ntxoptions.topofmarket.itch.v2.2.underlyingsymbol", ftypes.STRING, nil, nil, nil, "Denotes the unique symbol assigned to the underlying security within the Exchange System.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.ntxoptions.topofmarket.itch.v2.2.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.username = ProtoField.new("Username", "nasdaq.ntxoptions.topofmarket.itch.v2.2.username", ftypes.STRING, nil, nil, nil, "Session username")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.volume = ProtoField.new("Volume", "nasdaq.ntxoptions.topofmarket.itch.v2.2.volume", ftypes.UINT32, nil, nil, nil, "The number of contracts executed.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.volume_notation = ProtoField.new("Volume Notation", "nasdaq.ntxoptions.topofmarket.itch.v2.2.volumenotation", ftypes.STRING, nil, nil, nil, "Volume notation for the instrument.")

-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Framing
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_packet = ProtoField.new("Tcp Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.ntxoptions.topofmarket.itch.v2.2.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message = ProtoField.new("Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.message", ftypes.STRING, nil, nil, nil, "Mold Udp64 Message")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_header = ProtoField.new("Message Header", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messageheader", ftypes.STRING, nil, nil, nil, "Mold Udp 64 Message Header")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.packet = ProtoField.new("Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.packet", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.packet_header = ProtoField.new("Packet Header", "nasdaq.ntxoptions.topofmarket.itch.v2.2.packetheader", ftypes.STRING, nil, nil, nil, "Itch Mold Udp 64 Packet Header")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_packet = ProtoField.new("Tcp Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_packet_header = ProtoField.new("Tcp Packet Header", "nasdaq.ntxoptions.topofmarket.itch.v2.2.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NtxOptions TopOfMarket 2.2 Application Messages
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_and_ask_update_long_form_message = ProtoField.new("Best Bid And Ask Update Long Form Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bestbidandaskupdatelongformmessage", ftypes.STRING, nil, nil, nil, "This message is the same as the Best Bid AND Ask Update Message - Short Form described above except that Prices and Sizes are 4 byte Integers, the price having 4 implied decimal places.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_and_ask_update_short_form_message = ProtoField.new("Best Bid And Ask Update Short Form Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bestbidandaskupdateshortformmessage", ftypes.STRING, nil, nil, nil, "The options system will continuously calculate its best bid and offer position for active options contracts on the options market during the trading day.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_or_ask_update_long_form_message = ProtoField.new("Best Bid Or Ask Update Long Form Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bestbidoraskupdatelongformmessage", ftypes.STRING, nil, nil, nil, "This message is the same as the Best Bid OR Ask Update Message - Short Form described above except that Prices and Sizes are 4 byte Integers, the price having 4 implied decimal places.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_or_ask_update_short_form_message = ProtoField.new("Best Bid Or Ask Update Short Form Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.bestbidoraskupdateshortformmessage", ftypes.STRING, nil, nil, nil, "The options system will continuously calculate its best bid and offer position for active options contracts on the options market during the trading day. Whenever the best bid or ask position changes on one side but not the other side, the options system will send its best bid or ask update via this data feed for the affected security.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.broken_trade_report_message = ProtoField.new("Broken Trade Report Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.brokentradereportmessage", ftypes.STRING, nil, nil, nil, "Broken Trade Report Message indicates that a previously reported trade has been broken.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.derivative_directory_message = ProtoField.new("Derivative Directory Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.derivativedirectorymessage", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Nasdaq disseminates options symbol directory messages for all active options symbols in the system.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_replay_sequence_message = ProtoField.new("End Of Replay Sequence Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.endofreplaysequencemessage", ftypes.STRING, nil, nil, nil, "The End of replay Sequence message reflects the sequence number at the time replay of existing messages is complete.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.system_event_message = ProtoField.new("System Event Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.systemeventmessage", ftypes.STRING, nil, nil, nil, "The system event message type is used to signal a market or data feed handler event.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trade_report_message = ProtoField.new("Trade Report Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.tradereportmessage", ftypes.STRING, nil, nil, nil, "Trade Report Message indicates that a trade has occurred for an options contract.")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trading_action_message = ProtoField.new("Trading Action Message", "nasdaq.ntxoptions.topofmarket.itch.v2.2.tradingactionmessage", ftypes.STRING, nil, nil, nil, "The options system uses this administrative message to indicate the current trading status of an index or equity option within the options market.")

-- Nasdaq NtxOptions TopOfMarket 2.2 Session Messages
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_heartbeat_packet = ProtoField.new("Client Heartbeat Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.clientheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.ntxoptions.topofmarket.itch.v2.2.endofsession", ftypes.BYTES, nil, nil, nil, "Mold Udp64 end of session")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_session_packet = ProtoField.new("End Of Session Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.endofsessionpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.heartbeat = ProtoField.new("Heartbeat", "nasdaq.ntxoptions.topofmarket.itch.v2.2.heartbeat", ftypes.BYTES, nil, nil, nil, "Mold Udp64 heartbeat")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.logout_request_packet = ProtoField.new("Logout Request Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.logoutrequestpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_heartbeat_packet = ProtoField.new("Server Heartbeat Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.serverheartbeatpacket", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.ntxoptions.topofmarket.itch.v2.2.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Generated Fields
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_index = ProtoField.new("Message Index", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messageindex", ftypes.UINT16)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_sequence_number = ProtoField.new("Message Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.messagesequencenumber", ftypes.UINT64)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.ntxoptions.topofmarket.itch.v2.2.sequenceddatapacketsequencenumber", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.not_a_number = ProtoExpert.new("nasdaq.ntxoptions.topofmarket.itch.v2.2.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.undecoded = ProtoExpert.new("nasdaq.ntxoptions.topofmarket.itch.v2.2.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.trailing_bytes = ProtoExpert.new("nasdaq.ntxoptions.topofmarket.itch.v2.2.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.packet_length_too_small = ProtoExpert.new("nasdaq.ntxoptions.topofmarket.itch.v2.2.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Formatting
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
nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format = 3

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

-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.indexes = true
show.sequences = true

-- Register Nasdaq NtxOptions TopOfMarket Itch 2.2 Show Options
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_indexes = Pref.bool("Show Indexes", show.indexes, "Show generated repeating group index counts in the protocol tree")
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_headers then
    show.headers = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_structs then
    show.structs = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_structs
  end
  if show.indexes ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_indexes then
    show.indexes = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_indexes
  end
  if show.sequences ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_sequences then
    show.sequences = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.show_sequences
  end
  if nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format ~= omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.timestamp_format then
    nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.timestamp_format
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
nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation = {}
nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_frame = nil
nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.data = function(packet)
  local key = nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.key(packet)
  local data = nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.current = nil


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

-- ascii digits as an unsigned 64 bit value, nil when the run is no number
ascii_to_uint64 = function(str)
  -- UInt64.new reads a leading zero as octal, so "0045296" would read as 298
  local significant = str:match("^%s*0*(%d+)%s*$")

  if significant == nil then
    return nil
  end

  local value = UInt64.new(significant)

  -- UInt64.new stops at its maximum rather than failing, so a wider run is read back
  if #significant > 19 and tostring(value) ~= significant then
    return nil
  end

  return value
end


-- Mark a sized group whose fields read past its end; raise any other failure as it was
local function undecoded(failure, parent, expert, text)
  if not string.find(tostring(failure), "Range is out of bounds", 1, true) then
    error(failure, 0)
  end

  parent:add_proto_expert_info(expert, text)
end
-----------------------------------------------------------------------
-- Nasdaq NtxOptions TopOfMarket Itch 2.2 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session = {}

-- Size: Accepted Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Cust Size Long: Customer quantity on the ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long = {}

-- Size: Ask Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.size = 4

-- Parse: Ask Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.parse = TvbRange.uint

-- Display: Ask Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.display = function(value)
  return "Ask Cust Size Long: "..value
end

-- Dissect: Ask Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_cust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Cust Size Short: Customer quantity on the ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short = {}

-- Size: Ask Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.size = 2

-- Parse: Ask Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.parse = TvbRange.uint

-- Display: Ask Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.display = function(value)
  return "Ask Cust Size Short: "..value
end

-- Dissect: Ask Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_cust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Market Order Size Long: Number of market order contracts on the ask side

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long = {}

-- Size: Ask Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.size = 4

-- Parse: Ask Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.parse = TvbRange.uint

-- Display: Ask Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.display = function(value)
  return "Ask Market Order Size Long: "..value
end

-- Dissect: Ask Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_market_order_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Market Order Size Short: Number of market order contracts on the ask side

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short = {}

-- Size: Ask Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.size = 2

-- Parse: Ask Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.parse = TvbRange.uint

-- Display: Ask Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.display = function(value)
  return "Ask Market Order Size Short: "..value
end

-- Dissect: Ask Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_market_order_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Long: Best ask price in fixed point format with 6 whole number places followed by 4
-- decimal digits

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long = {}

-- Size: Ask Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.size = 4

-- Parse: Ask Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.parse = TvbRange.int

-- Display: Ask Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.display = function(value)
  return "Ask Price Long: "..value
end

-- Translate: Ask Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Ask Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Price Short: Best ask price in fixed point format with 3 whole number places followed by 2
-- decimal digits

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short = {}

-- Size: Ask Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.size = 2

-- Parse: Ask Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.parse = TvbRange.uint

-- Display: Ask Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.display = function(value)
  return "Ask Price Short: "..value
end

-- Translate: Ask Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Ask Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask ProCust Size Long: Customer professional quantity on the ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long = {}

-- Size: Ask ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.size = 4

-- Parse: Ask ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.parse = TvbRange.uint

-- Display: Ask ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.display = function(value)
  return "Ask ProCust Size Long: "..value
end

-- Dissect: Ask ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_procust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask ProCust Size Short: Customer professional quantity on the ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short = {}

-- Size: Ask ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.size = 2

-- Parse: Ask ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.parse = TvbRange.uint

-- Display: Ask ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.display = function(value)
  return "Ask ProCust Size Short: "..value
end

-- Dissect: Ask ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_procust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Long: Aggregated number of contracts on the ask side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long = {}

-- Size: Ask Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.size = 4

-- Parse: Ask Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.parse = TvbRange.uint

-- Display: Ask Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.display = function(value)
  return "Ask Size Long: "..value
end

-- Dissect: Ask Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Ask Size Short: Aggregated number of contracts on the ask side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short = {}

-- Size: Ask Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.size = 2

-- Parse: Ask Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.parse = TvbRange.uint

-- Display: Ask Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.display = function(value)
  return "Ask Size Short: "..value
end

-- Dissect: Ask Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.ask_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Cust Size Long: Customer quantity on the bid side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long = {}

-- Size: Bid Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.size = 4

-- Parse: Bid Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.parse = TvbRange.uint

-- Display: Bid Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.display = function(value)
  return "Bid Cust Size Long: "..value
end

-- Dissect: Bid Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_cust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Cust Size Short: Customer quantity on the bid side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short = {}

-- Size: Bid Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.size = 2

-- Parse: Bid Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.parse = TvbRange.uint

-- Display: Bid Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.display = function(value)
  return "Bid Cust Size Short: "..value
end

-- Dissect: Bid Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_cust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Market Order Size Long: Number of market order contracts on the bid side

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long = {}

-- Size: Bid Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.size = 4

-- Parse: Bid Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.parse = TvbRange.uint

-- Display: Bid Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.display = function(value)
  return "Bid Market Order Size Long: "..value
end

-- Dissect: Bid Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_market_order_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Market Order Size Short: Number of market order contracts on the bid side

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short = {}

-- Size: Bid Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.size = 2

-- Parse: Bid Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.parse = TvbRange.uint

-- Display: Bid Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.display = function(value)
  return "Bid Market Order Size Short: "..value
end

-- Dissect: Bid Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_market_order_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Long: Best bid price in fixed point format with 6 whole number places followed by 4
-- decimal digits

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long = {}

-- Size: Bid Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.size = 4

-- Parse: Bid Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.parse = TvbRange.int

-- Display: Bid Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.display = function(value)
  return "Bid Price Long: "..value
end

-- Translate: Bid Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Bid Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Price Short: Best bid price in fixed point format with 3 whole number places followed by 2
-- decimal digits

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short = {}

-- Size: Bid Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.size = 2

-- Parse: Bid Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.parse = TvbRange.uint

-- Display: Bid Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.display = function(value)
  return "Bid Price Short: "..value
end

-- Translate: Bid Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Bid Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid ProCust Size Long: Customer professional quantity on the bid side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long = {}

-- Size: Bid ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.size = 4

-- Parse: Bid ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.parse = TvbRange.uint

-- Display: Bid ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.display = function(value)
  return "Bid ProCust Size Long: "..value
end

-- Dissect: Bid ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_procust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid ProCust Size Short: Customer professional quantity on the bid side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short = {}

-- Size: Bid ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.size = 2

-- Parse: Bid ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.parse = TvbRange.uint

-- Display: Bid ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.display = function(value)
  return "Bid ProCust Size Short: "..value
end

-- Dissect: Bid ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_procust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Long: Aggregated number of contracts on the bid side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long = {}

-- Size: Bid Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.size = 4

-- Parse: Bid Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.parse = TvbRange.uint

-- Display: Bid Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.display = function(value)
  return "Bid Size Long: "..value
end

-- Dissect: Bid Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Bid Size Short: Aggregated number of contracts on the bid side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short = {}

-- Size: Bid Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.size = 2

-- Parse: Bid Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.parse = TvbRange.uint

-- Display: Bid Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.display = function(value)
  return "Bid Size Short: "..value
end

-- Dissect: Bid Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.bid_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Closing Type: Denotes which System Event is used to determine when trading ceases in this symbol.

nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type = {}

-- Size: Closing Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.size = 1

-- Parse: Closing Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.parse = TvbRange.string

-- Display: Closing Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.labels = {
  ["N"] = "Closing Type: Normal Hours (N)",
  ["L"] = "Closing Type: Late Hours (L)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.labels[value] or "Closing Type: Unknown("..value..")"
end

-- Dissect: Closing Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.closing_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cross Id: The unique identifier assigned by the system to the execution.

nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id = {}

-- Size: Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.size = 4

-- Parse: Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.parse = TvbRange.uint

-- Display: Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.display = function(value)
  return "Cross Id: "..value
end

-- Dissect: Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Current Trading State: Reflects the current trading state for the options security in the options
-- market.

nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state = {}

-- Size: Current Trading State
nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.size = 1

-- Parse: Current Trading State
nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.parse = TvbRange.string

-- Display: Current Trading State
nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.labels = {
  ["H"] = "Current Trading State: Halt In Effect (H)",
  ["B"] = "Current Trading State: Buy Side Trading Suspended (B)",
  ["S"] = "Current Trading State: Sell Side Trading Suspended (S)",
  ["I"] = "Current Trading State: Pre Open (I)",
  ["O"] = "Current Trading State: Opening Auction (O)",
  ["R"] = "Current Trading State: Re Opening (R)",
  ["T"] = "Current Trading State: Continuous Trading (T)",
  ["X"] = "Current Trading State: Closed (X)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.labels[value] or "Current Trading State: Unknown("..value..")"
end

-- Dissect: Current Trading State
nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.current_trading_state, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Size Long: Customer quantity on the bid or ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long = {}

-- Size: Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.size = 4

-- Parse: Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.parse = TvbRange.uint

-- Display: Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.display = function(value)
  return "Cust Size Long: "..value
end

-- Dissect: Cust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Cust Size Short: Customer quantity on the bid or ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short = {}

-- Size: Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.size = 2

-- Parse: Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.parse = TvbRange.uint

-- Display: Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.display = function(value)
  return "Cust Size Short: "..value
end

-- Dissect: Cust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.cust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_text = {}

-- Display: Debug Text
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- End Of Replay Sequence Number: Sequence number once the replay is complete.

nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number = {}

-- Size: End Of Replay Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.size = 20

-- Display: End Of Replay Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.display = function(value)
  return "End Of Replay Sequence Number: "..value
end

-- Dissect: End Of Replay Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_replay_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Event Code: Refer to System Event Codes below

nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code = {}

-- Size: Event Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.size = 1

-- Parse: Event Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.parse = TvbRange.string

-- Display: Event Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.labels = {
  ["O"] = "Event Code: Start Of Messages (O)",
  ["S"] = "Event Code: Start Of System Hours (S)",
  ["Q"] = "Event Code: Start Of Opening Process (Q)",
  ["N"] = "Event Code: End Of Normal Hours Processing (N)",
  ["L"] = "Event Code: End Of Late Hours Processing (L)",
  ["E"] = "Event Code: End Of System Hours (E)",
  ["C"] = "Event Code: End Of Messages (C)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.labels[value] or "Event Code: Unknown("..value..")"
end

-- Dissect: Event Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.event_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Date: Day of the Month of expiration (1-31)

nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date = {}

-- Size: Expiration Date
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.size = 1

-- Parse: Expiration Date
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.parse = TvbRange.uint

-- Display: Expiration Date
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.display = function(value)
  return "Expiration Date: "..value
end

-- Dissect: Expiration Date
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_date, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Month: Expiration Month of the option (1-12)

nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month = {}

-- Size: Expiration Month
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.size = 1

-- Parse: Expiration Month
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.parse = TvbRange.uint

-- Display: Expiration Month
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.display = function(value)
  return "Expiration Month: "..value
end

-- Dissect: Expiration Month
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_month, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Expiration Year: Last two digits of the year of the option expiration

nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year = {}

-- Size: Expiration Year
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.size = 1

-- Parse: Expiration Year
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.parse = TvbRange.uint

-- Display: Expiration Year
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.display = function(value)
  return "Expiration Year: "..value
end

-- Dissect: Expiration Year
nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.expiration_year, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Explicit Strike Price: Explicit strike price. Refer to Data Types for field processing notes.

nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price = {}

-- Size: Explicit Strike Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.size = 4

-- Parse: Explicit Strike Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.parse = TvbRange.int

-- Display: Explicit Strike Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.display = function(value)
  return "Explicit Strike Price: "..value
end

-- Translate: Explicit Strike Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Explicit Strike Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.explicit_strike_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Financial Product: Financial product type.

nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product = {}

-- Size: Financial Product
nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.size = 2

-- Parse: Financial Product
nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.display = function(value)
  return "Financial Product: "..value
end

-- Dissect: Financial Product
nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Id: Integer ID of the option, as defined in the Options Directory Message.

nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id = {}

-- Size: Instrument Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size = 4

-- Parse: Instrument Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.parse = TvbRange.uint

-- Display: Instrument Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.display = function(value)
  return "Instrument Id: "..value
end

-- Dissect: Instrument Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.instrument_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Instrument Long Name: Long name of the instrument.

nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name = {}

-- Size: Instrument Long Name
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.size = 16

-- Display: Instrument Long Name
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.display = function(value)
  return "Instrument Long Name: "..value
end

-- Dissect: Instrument Long Name
nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.instrument_long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: International Securities Identification Number.

nasdaq_ntxoptions_topofmarket_itch_v2_2.isin = {}

-- Size: Isin
nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.size = 12

-- Display: Isin
nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Order Size Long: Number of market order contracts on the bid or ask side

nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long = {}

-- Size: Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.size = 4

-- Parse: Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.parse = TvbRange.uint

-- Display: Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.display = function(value)
  return "Market Order Size Long: "..value
end

-- Dissect: Market Order Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_order_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Order Size Short: Number of market order contracts on the bid or ask side

nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short = {}

-- Size: Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.size = 2

-- Parse: Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.parse = TvbRange.uint

-- Display: Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.display = function(value)
  return "Market Order Size Short: "..value
end

-- Dissect: Market Order Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_order_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Market Segment Id: Market segment identifier.

nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id = {}

-- Size: Market Segment Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.size = 1

-- Parse: Market Segment Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.parse = TvbRange.string

-- Display: Market Segment Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.display = function(value)
  return "Market Segment Id: "..value
end

-- Dissect: Market Segment Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.market_segment_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Count: Number of messages to follow this header

nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count = {}

-- Size: Message Count
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.size = 2

-- Parse: Message Count
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.parse = TvbRange.uint

-- Display: Message Count
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.display = function(value)
  return "Message Count: "..value
end

-- Dissect: Message Count
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_count, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Length: Length of data message not including this field

nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length = {}

-- Size: Message Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.size = 2

-- Parse: Message Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.parse = TvbRange.uint

-- Display: Message Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.display = function(value)
  return "Message Length: "..value
end

-- Dissect: Message Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Message Type: Code identifying this message type

nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type = {}

-- Size: Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.size = 1

-- Parse: Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.parse = TvbRange.string

-- Display: Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.labels = {
  ["S"] = "Message Type: System Event Message (S)",
  ["R"] = "Message Type: Derivative Directory Message (R)",
  ["H"] = "Message Type: Trading Action Message (H)",
  ["q"] = "Message Type: Best Bid And Ask Update Short Form Message (q)",
  ["Q"] = "Message Type: Best Bid And Ask Update Long Form Message (Q)",
  ["b"] = "Message Type: Best Bid Or Ask Update Short Form Message (b)",
  ["B"] = "Message Type: Best Bid Or Ask Update Long Form Message (B)",
  ["T"] = "Message Type: Trade Report Message (T)",
  ["X"] = "Message Type: Broken Trade Report Message (X)",
  ["a"] = "Message Type: Best Ask Update Short Form Message (a)",
  ["A"] = "Message Type: Best Ask Update Long Form Message (A)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.labels[value] or "Message Type: Unknown("..value..")"
end

-- Dissect: Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mic: Market Identifier Code.

nasdaq_ntxoptions_topofmarket_itch_v2_2.mic = {}

-- Size: Mic
nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.size = 4

-- Display: Mic
nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.display = function(value)
  return "Mic: "..value
end

-- Dissect: Mic
nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.mic, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Mpv: Minimum Price Variation for this option.

nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv = {}

-- Size: Mpv
nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.size = 1

-- Parse: Mpv
nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.parse = TvbRange.string

-- Display: Mpv
nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.labels = {
  ["E"] = "Mpv: Penny Everywhere (E)",
  ["S"] = "Mpv: Scaled (S)",
  ["P"] = "Mpv: Penny Pilot (P)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.labels[value] or "Mpv: Unknown("..value..")"
end

-- Dissect: Mpv
nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.mpv, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Option Type: "C" = Call option, "P" = Put option, "N" = Not Applicable

nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type = {}

-- Size: Option Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.size = 1

-- Parse: Option Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.parse = TvbRange.string

-- Display: Option Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.labels = {
  ["C"] = "Option Type: Call Option (C)",
  ["P"] = "Option Type: Put Option (P)",
  ["N"] = "Option Type: Na (N)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.labels[value] or "Option Type: Unknown("..value..")"
end

-- Dissect: Option Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.option_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Cross Id: The Cross ID of the original trade that is being broken.

nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id = {}

-- Size: Original Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.size = 4

-- Parse: Original Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.parse = TvbRange.uint

-- Display: Original Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.display = function(value)
  return "Original Cross Id: "..value
end

-- Dissect: Original Cross Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_cross_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Price: The price of the original trade that is being broken.

nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price = {}

-- Size: Original Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.size = 4

-- Parse: Original Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.parse = TvbRange.int

-- Display: Original Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.display = function(value)
  return "Original Price: "..value
end

-- Translate: Original Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.translate = function(raw)
  return raw/10000
end

-- Dissect: Original Price
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Original Volume: The number of contracts of the original trade that is being broken.

nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume = {}

-- Size: Original Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.size = 4

-- Parse: Original Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.parse = TvbRange.uint

-- Display: Original Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.display = function(value)
  return "Original Volume: "..value
end

-- Dissect: Original Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.original_volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length = {}

-- Size: Packet Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.size = 2

-- Parse: Packet Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_ntxoptions_topofmarket_itch_v2_2.password = {}

-- Size: Password
nasdaq_ntxoptions_topofmarket_itch_v2_2.password.size = 10

-- Display: Password
nasdaq_ntxoptions_topofmarket_itch_v2_2.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_ntxoptions_topofmarket_itch_v2_2.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Long: Best bid or ask price in fixed point format with 6 whole number places followed by 4
-- decimal digits, the side determined by Message Type.

nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long = {}

-- Size: Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.size = 4

-- Parse: Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.parse = TvbRange.int

-- Display: Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.display = function(value)
  return "Price Long: "..value
end

-- Translate: Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.translate = function(raw)
  return raw/10000
end

-- Dissect: Price Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Notation: Price notation for the instrument.

nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation = {}

-- Size: Price Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.size = 1

-- Parse: Price Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.parse = TvbRange.string

-- Display: Price Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.display = function(value)
  return "Price Notation: "..value
end

-- Dissect: Price Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_notation, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price Short: Best bid or Ask price in fixed point format with 3 whole number places followed by 2
-- decimal digits

nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short = {}

-- Size: Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.size = 2

-- Parse: Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.parse = TvbRange.uint

-- Display: Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.display = function(value)
  return "Price Short: "..value
end

-- Translate: Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.translate = function(raw)
  return raw/100
end

-- Dissect: Price Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.size
  local range = buffer(offset, length)
  local raw = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.parse(range)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.translate(raw)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.price_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- ProCust Size Long: Customer professional quantity on the bid or ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long = {}

-- Size: ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.size = 4

-- Parse: ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.parse = TvbRange.uint

-- Display: ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.display = function(value)
  return "ProCust Size Long: "..value
end

-- Dissect: ProCust Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.procust_size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- ProCust Size Short: Customer professional quantity on the bid or ask side.

nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short = {}

-- Size: ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.size = 2

-- Parse: ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.parse = TvbRange.uint

-- Display: ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.display = function(value)
  return "ProCust Size Short: "..value
end

-- Dissect: ProCust Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.procust_size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quote Condition

nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition = {}

-- Size: Quote Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size = 1

-- Parse: Quote Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.parse = TvbRange.string

-- Display: Quote Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.display = function(value)
  if value == " " then
    return "Quote Condition: Regular Quoteautox Eligible (<whitespace>)"
  end
  if value == "X" then
    return "Quote Condition: Ask Side Not Firm Bid Side Firm (X)"
  end
  if value == "Y" then
    return "Quote Condition: Bid Side Not Firm Ask Side Firm (Y)"
  end

  return "Quote Condition: Unknown("..value..")"
end

-- Dissect: Quote Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.quote_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session = {}

-- Size: Requested Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.size = 10

-- Display: Requested Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Security Symbol: Denotes the option root symbol (security symbol)

nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol = {}

-- Size: Security Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.size = 6

-- Display: Security Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.display = function(value)
  return "Security Symbol: "..value
end

-- Dissect: Security Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.security_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Sequence number of the first message to follow this header

nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number = {}

-- Size: Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.size = 8

-- Parse: Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.parse = TvbRange.uint64

-- Display: Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.labels = {
  ["S"] = "Sequenced Message Type: System Event Message (S)",
  ["R"] = "Sequenced Message Type: Derivative Directory Message (R)",
  ["H"] = "Sequenced Message Type: Trading Action Message (H)",
  ["q"] = "Sequenced Message Type: Best Bid And Ask Update Short Form Message (q)",
  ["Q"] = "Sequenced Message Type: Best Bid And Ask Update Long Form Message (Q)",
  ["b"] = "Sequenced Message Type: Best Bid Or Ask Update Short Form Message (b)",
  ["B"] = "Sequenced Message Type: Best Bid Or Ask Update Long Form Message (B)",
  ["T"] = "Sequenced Message Type: Trade Report Message (T)",
  ["X"] = "Sequenced Message Type: Broken Trade Report Message (X)",
  ["M"] = "Sequenced Message Type: End Of Replay Sequence Message (M)",
  ["a"] = "Sequenced Message Type: Best Ask Update Short Form Message (a)",
  ["A"] = "Sequenced Message Type: Best Ask Update Long Form Message (A)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Session: Identity of the multicast session

nasdaq_ntxoptions_topofmarket_itch_v2_2.session = {}

-- Size: Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.session.size = 10

-- Display: Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.session.display = function(value)
  -- Check if field has value
  if value == nil or value == '' then
    return "Session: No Value"
  end

  return "Session: "..value
end

-- Dissect: Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.session.size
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

  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Long: Aggregated number of contracts on the bid or ask side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long = {}

-- Size: Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.size = 4

-- Parse: Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.parse = TvbRange.uint

-- Display: Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.display = function(value)
  return "Size Long: "..value
end

-- Dissect: Size Long
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.size_long, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Size Short: Aggregated number of contracts on the bid or ask side being displayed in the options
-- market at the current time.

nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short = {}

-- Size: Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.size = 2

-- Parse: Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.parse = TvbRange.uint

-- Display: Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.display = function(value)
  return "Size Short: "..value
end

-- Dissect: Size Short
nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.size_short, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size Table Id: Tick Size Table ID for the instrument.

nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id = {}

-- Size: Tick Size Table Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.size = 2

-- Parse: Tick Size Table Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.parse = TvbRange.uint

-- Display: Tick Size Table Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.display = function(value)
  return "Tick Size Table Id: "..value
end

-- Dissect: Tick Size Table Id
nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tick_size_table_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp: Nanoseconds since midnight.

nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp = {}

-- Size: Timestamp
nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size = 8

-- Parse: Timestamp
nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.parse = TvbRange.uint64

-- Display: Timestamp
nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.display = function(value, buffer, offset, packet, parent)
  -- Raw display mode
  if nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format == 0 then
    return "Timestamp: "..value
  end

  -- Parse nanoseconds since midnight
  local seconds = (value / UInt64(1000000000)):tonumber()
  local nanoseconds = (value % UInt64(1000000000)):tonumber()

  -- Full datetime mode (the day the frame that carried it settled on)
  if nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format >= 2 and packet then
    local capture_time = type(packet.abs_ts) == "number" and packet.abs_ts or packet.abs_ts:tonumber()

    -- A frame a file handler read states no instant and reads as the epoch
    if capture_time >= 86400 then
      -- The venue's midnight: the frame's instant less the time of day it states
      local settled = math.floor((capture_time - seconds) / 900 + 0.5) * 900

      -- The zone's own date and clock, in the zone it keeps
      if nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format == 4 then
        local day = math.floor(settled / 86400 + 0.5) * 86400

        return "Timestamp: "..os.date("!%Y-%m-%d %H:%M:%S.", day + seconds)..string.format("%09d", nanoseconds).." America/New York"
      end

      local format = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
      return "Timestamp: "..os.date(format, settled + seconds)..string.format("%09d", nanoseconds)
    end
  end

  -- Time of day mode
  return "Timestamp: "..os.date("!%H:%M:%S.", seconds)..string.format("%09d", nanoseconds)
end

-- Dissect: Timestamp
nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.timestamp, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tracking Number: Internal system tracking number

nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number = {}

-- Size: Tracking Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size = 2

-- Parse: Tracking Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.parse = TvbRange.uint

-- Display: Tracking Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.display = function(value)
  return "Tracking Number: "..value
end

-- Dissect: Tracking Number
nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tracking_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tradable: Denotes whether or not this option is tradable at the exchange.

nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable = {}

-- Size: Tradable
nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.size = 1

-- Parse: Tradable
nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.parse = TvbRange.string

-- Display: Tradable
nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.labels = {
  ["Y"] = "Tradable: Instrument Is Tradable (Y)",
  ["N"] = "Tradable: Instrument Is Not Tradable (N)",
}

nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.display = function(value)
  return nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.labels[value] or "Tradable: Unknown("..value..")"
end

-- Dissect: Tradable
nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.tradable, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trade Condition: Trade condition of the execution.

nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition = {}

-- Size: Trade Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.size = 1

-- Parse: Trade Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.parse = TvbRange.string

-- Display: Trade Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.display = function(value)
  return "Trade Condition: "..value
end

-- Dissect: Trade Condition
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trade_condition, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency: Trading currency for the instrument.

nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency = {}

-- Size: Trading Currency
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Underlying Symbol: Denotes the unique symbol assigned to the underlying security within the
-- Exchange System.

nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol = {}

-- Size: Underlying Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.size = 13

-- Display: Underlying Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.display = function(value)
  return "Underlying Symbol: "..value
end

-- Dissect: Underlying Symbol
nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.underlying_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_ntxoptions_topofmarket_itch_v2_2.username = {}

-- Size: Username
nasdaq_ntxoptions_topofmarket_itch_v2_2.username.size = 6

-- Display: Username
nasdaq_ntxoptions_topofmarket_itch_v2_2.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_ntxoptions_topofmarket_itch_v2_2.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume: The number of contracts executed.

nasdaq_ntxoptions_topofmarket_itch_v2_2.volume = {}

-- Size: Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.size = 4

-- Parse: Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.parse = TvbRange.uint

-- Display: Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.display = function(value)
  return "Volume: "..value
end

-- Dissect: Volume
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.volume, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Volume Notation: Volume notation for the instrument.

nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation = {}

-- Size: Volume Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.size = 1

-- Parse: Volume Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.parse = TvbRange.string

-- Display: Volume Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.display = function(value)
  return "Volume Notation: "..value
end

-- Dissect: Volume Notation
nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.size
  local range = buffer(offset, length)
  local value = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.parse(range)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.volume_notation, range, value, display)

  return offset + length, value
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NtxOptions TopOfMarket Itch 2.2
-----------------------------------------------------------------------

-- ***********************************************************************
-- Broken Trade Report Message: Broken Trade Report Message indicates that a previously reported
-- trade has been broken.

nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message = {}

-- Size: Broken Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.size

-- Display: Broken Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Broken Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Original Cross Id: Integer
  index, original_cross_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_cross_id.dissect(buffer, index, packet, parent)

  -- Original Price: Integer
  index, original_price = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_price.dissect(buffer, index, packet, parent)

  -- Original Volume: Integer
  index, original_volume = nasdaq_ntxoptions_topofmarket_itch_v2_2.original_volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Broken Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.broken_trade_report_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trade Report Message: Trade Report Message indicates that a trade has occurred for an options
-- contract.

nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message = {}

-- Size: Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.size

-- Display: Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Cross Id: Integer
  index, cross_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.cross_id.dissect(buffer, index, packet, parent)

  -- Trade Condition: Alpha
  index, trade_condition = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_condition.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.dissect(buffer, index, packet, parent)

  -- Volume: Integer
  index, volume = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trade Report Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trade_report_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Or Ask Update Long Form Message: This message is the same as the Best Bid OR Ask Update
-- Message - Short Form described above except that Prices and Sizes are 4 byte Integers, the price
-- having 4 implied decimal places.

nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message = {}

-- Size: Best Bid Or Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.size

-- Display: Best Bid Or Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Or Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Order Size Long: Integer
  index, market_order_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_long.dissect(buffer, index, packet, parent)

  -- Price Long: Integer
  index, price_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_long.dissect(buffer, index, packet, parent)

  -- Size Long: Integer
  index, size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_long.dissect(buffer, index, packet, parent)

  -- Cust Size Long: Integer
  index, cust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_long.dissect(buffer, index, packet, parent)

  -- ProCust Size Long: Integer
  index, procust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Or Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_or_ask_update_long_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid Or Ask Update Short Form Message: The options system will continuously calculate its
-- best bid and offer position for active options contracts on the options market during the trading
-- day. Whenever the best bid or ask position changes on one side but not the other side, the
-- options system will send its best bid or ask update via this data feed for the affected security.

nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message = {}

-- Size: Best Bid Or Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.size

-- Display: Best Bid Or Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid Or Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.dissect(buffer, index, packet, parent)

  -- Market Order Size Short: Integer
  index, market_order_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_order_size_short.dissect(buffer, index, packet, parent)

  -- Price Short: Integer
  index, price_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_short.dissect(buffer, index, packet, parent)

  -- Size Short: Integer
  index, size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.size_short.dissect(buffer, index, packet, parent)

  -- Cust Size Short: Integer
  index, cust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.cust_size_short.dissect(buffer, index, packet, parent)

  -- ProCust Size Short: Integer
  index, procust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.procust_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid Or Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_or_ask_update_short_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid And Ask Update Long Form Message: This message is the same as the Best Bid AND Ask
-- Update Message - Short Form described above except that Prices and Sizes are 4 byte Integers, the
-- price having 4 implied decimal places.

nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message = {}

-- Size: Best Bid And Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.size

-- Display: Best Bid And Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid And Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Market Order Size Long: Integer
  index, bid_market_order_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_long.dissect(buffer, index, packet, parent)

  -- Bid Price Long: Integer
  index, bid_price_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_long.dissect(buffer, index, packet, parent)

  -- Bid Size Long: Integer
  index, bid_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_long.dissect(buffer, index, packet, parent)

  -- Bid Cust Size Long: Integer
  index, bid_cust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_long.dissect(buffer, index, packet, parent)

  -- Bid ProCust Size Long: Integer
  index, bid_procust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_long.dissect(buffer, index, packet, parent)

  -- Ask Market Order Size Long: Integer
  index, ask_market_order_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_long.dissect(buffer, index, packet, parent)

  -- Ask Price Long: Integer
  index, ask_price_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_long.dissect(buffer, index, packet, parent)

  -- Ask Size Long: Integer
  index, ask_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_long.dissect(buffer, index, packet, parent)

  -- Ask Cust Size Long: Integer
  index, ask_cust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_long.dissect(buffer, index, packet, parent)

  -- Ask ProCust Size Long: Integer
  index, ask_procust_size_long = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_long.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid And Ask Update Long Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_and_ask_update_long_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Best Bid And Ask Update Short Form Message: The options system will continuously calculate its
-- best bid and offer position for active options contracts on the options market during the trading
-- day.

nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message = {}

-- Size: Best Bid And Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.size

-- Display: Best Bid And Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Best Bid And Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Quote Condition: Alpha
  index, quote_condition = nasdaq_ntxoptions_topofmarket_itch_v2_2.quote_condition.dissect(buffer, index, packet, parent)

  -- Bid Market Order Size Short: Integer
  index, bid_market_order_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_market_order_size_short.dissect(buffer, index, packet, parent)

  -- Bid Price Short: Integer
  index, bid_price_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_price_short.dissect(buffer, index, packet, parent)

  -- Bid Size Short: Integer
  index, bid_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_size_short.dissect(buffer, index, packet, parent)

  -- Bid Cust Size Short: Integer
  index, bid_cust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_cust_size_short.dissect(buffer, index, packet, parent)

  -- Bid ProCust Size Short: Integer
  index, bid_procust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.bid_procust_size_short.dissect(buffer, index, packet, parent)

  -- Ask Market Order Size Short: Integer
  index, ask_market_order_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_market_order_size_short.dissect(buffer, index, packet, parent)

  -- Ask Price Short: Integer
  index, ask_price_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_price_short.dissect(buffer, index, packet, parent)

  -- Ask Size Short: Integer
  index, ask_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_size_short.dissect(buffer, index, packet, parent)

  -- Ask Cust Size Short: Integer
  index, ask_cust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_cust_size_short.dissect(buffer, index, packet, parent)

  -- Ask ProCust Size Short: Integer
  index, ask_procust_size_short = nasdaq_ntxoptions_topofmarket_itch_v2_2.ask_procust_size_short.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Best Bid And Ask Update Short Form Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.best_bid_and_ask_update_short_form_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Trading Action Message: The options system uses this administrative message to indicate the
-- current trading status of an index or equity option within the options market.

nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message = {}

-- Size: Trading Action Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.size

-- Display: Trading Action Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Trading Action Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Current Trading State: Alpha
  index, current_trading_state = nasdaq_ntxoptions_topofmarket_itch_v2_2.current_trading_state.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Trading Action Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.trading_action_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Derivative Directory Message: At the start of each trading day, Nasdaq disseminates options
-- symbol directory messages for all active options symbols in the system.

nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message = {}

-- Size: Derivative Directory Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.size

-- Display: Derivative Directory Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Derivative Directory Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Instrument Id: Integer
  index, instrument_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_id.dissect(buffer, index, packet, parent)

  -- Security Symbol: Alphanumeric
  index, security_symbol = nasdaq_ntxoptions_topofmarket_itch_v2_2.security_symbol.dissect(buffer, index, packet, parent)

  -- Expiration Year: Integer
  index, expiration_year = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_year.dissect(buffer, index, packet, parent)

  -- Expiration Month: Integer
  index, expiration_month = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_month.dissect(buffer, index, packet, parent)

  -- Expiration Date: Integer
  index, expiration_date = nasdaq_ntxoptions_topofmarket_itch_v2_2.expiration_date.dissect(buffer, index, packet, parent)

  -- Explicit Strike Price: Integer
  index, explicit_strike_price = nasdaq_ntxoptions_topofmarket_itch_v2_2.explicit_strike_price.dissect(buffer, index, packet, parent)

  -- Option Type: Alpha
  index, option_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.option_type.dissect(buffer, index, packet, parent)

  -- Underlying Symbol: Alphanumeric
  index, underlying_symbol = nasdaq_ntxoptions_topofmarket_itch_v2_2.underlying_symbol.dissect(buffer, index, packet, parent)

  -- Closing Type: Alpha
  index, closing_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.closing_type.dissect(buffer, index, packet, parent)

  -- Tradable: Alpha
  index, tradable = nasdaq_ntxoptions_topofmarket_itch_v2_2.tradable.dissect(buffer, index, packet, parent)

  -- Mpv: Alpha
  index, mpv = nasdaq_ntxoptions_topofmarket_itch_v2_2.mpv.dissect(buffer, index, packet, parent)

  -- Isin: Alphanumeric
  index, isin = nasdaq_ntxoptions_topofmarket_itch_v2_2.isin.dissect(buffer, index, packet, parent)

  -- Tick Size Table Id: Integer
  index, tick_size_table_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.tick_size_table_id.dissect(buffer, index, packet, parent)

  -- Price Notation: Alpha
  index, price_notation = nasdaq_ntxoptions_topofmarket_itch_v2_2.price_notation.dissect(buffer, index, packet, parent)

  -- Volume Notation: Alpha
  index, volume_notation = nasdaq_ntxoptions_topofmarket_itch_v2_2.volume_notation.dissect(buffer, index, packet, parent)

  -- Financial Product: Integer
  index, financial_product = nasdaq_ntxoptions_topofmarket_itch_v2_2.financial_product.dissect(buffer, index, packet, parent)

  -- Market Segment Id: Alpha
  index, market_segment_id = nasdaq_ntxoptions_topofmarket_itch_v2_2.market_segment_id.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_currency.dissect(buffer, index, packet, parent)

  -- Mic: Alpha
  index, mic = nasdaq_ntxoptions_topofmarket_itch_v2_2.mic.dissect(buffer, index, packet, parent)

  -- Instrument Long Name: Alpha
  index, instrument_long_name = nasdaq_ntxoptions_topofmarket_itch_v2_2.instrument_long_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Derivative Directory Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.derivative_directory_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- System Event Message: The system event message type is used to signal a market or data feed
-- handler event.

nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message = {}

-- Size: System Event Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.size

-- Display: System Event Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: System Event Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Tracking Number: Integer
  index, tracking_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.tracking_number.dissect(buffer, index, packet, parent)

  -- Timestamp: Integer
  index, timestamp = nasdaq_ntxoptions_topofmarket_itch_v2_2.timestamp.dissect(buffer, index, packet, parent)

  -- Event Code: Alpha
  index, event_code = nasdaq_ntxoptions_topofmarket_itch_v2_2.event_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: System Event Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.system_event_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Udp Payload: Branch

nasdaq_ntxoptions_topofmarket_itch_v2_2.udp_payload = {}

-- Dispatch: Udp Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.udp_payload.dispatch = {
  ["S"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.dissect,
  ["R"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.dissect,
  ["H"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.dissect,
  ["q"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.dissect,
  ["Q"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.dissect,
  ["b"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.dissect,
  ["B"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.dissect,
  ["T"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.dissect,
  ["X"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.dissect,
  ["a"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.dissect,
  ["A"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.dissect,
}

-- Dissect: Udp Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.udp_payload.dissect = function(buffer, offset, packet, parent, message_type)
  local dissect = nasdaq_ntxoptions_topofmarket_itch_v2_2.udp_payload.dispatch[message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Message Header: Mold Udp 64 Message Header

nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header = {}

-- Size: Message Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.size

-- Display: Message Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Message Length: 2 Byte Unsigned Fixed Width Integer
  index, message_length = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_length.dissect(buffer, index, packet, parent)

  -- Message Type: 1 Byte Ascii String Enum with 11 values
  index, message_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Message Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Message: Mold Udp64 Message

nasdaq_ntxoptions_topofmarket_itch_v2_2.message = {}

-- Read runtime size of: Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.message.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Message Length
  local message_length = buffer(offset, 2):uint()

  return message_length + 2
end

-- Display: Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.message.fields = function(buffer, offset, packet, parent, size_of_message, message_index)
  local index = offset

  -- Implicit Message Index
  if message_index ~= nil and show.indexes then
    local iteration = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_index, message_index)
    tree.set_generated(iteration)
  end

  -- Implicit Message Sequence Number
  if message_index ~= nil and show.sequences and nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_sequence ~= nil then
    local sequence = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message_sequence_number, UInt64.new(nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_sequence + message_index - 1))
    tree.set_generated(sequence)
  end

  -- Message Header: Struct of 2 fields
  index, message_header = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Type
  local message_type = buffer(index - 1, 1):string()

  -- Udp Payload: Runtime Type with 9 branches
  index = nasdaq_ntxoptions_topofmarket_itch_v2_2.udp_payload.dissect(buffer, index, packet, parent, message_type)

  return index
end

-- Dissect: Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.message.dissect = function(buffer, offset, packet, parent, size_of_message, message_index)
  local size_of_message = nasdaq_ntxoptions_topofmarket_itch_v2_2.message.size(buffer, offset)
  local index = offset + size_of_message

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.message, buffer(offset, 0))
    local current = nasdaq_ntxoptions_topofmarket_itch_v2_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)
    tree.set_len(parent, size_of_message)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.message.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_topofmarket_itch_v2_2.message.fields(buffer, offset, packet, parent, size_of_message, message_index)

    return index
  end
end

-- ***********************************************************************
-- End Of Session: Mold Udp64 end of session

nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session = {}

-- Display: End Of Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Heartbeat: Mold Udp64 heartbeat

nasdaq_ntxoptions_topofmarket_itch_v2_2.heartbeat = {}

-- Display: Heartbeat
nasdaq_ntxoptions_topofmarket_itch_v2_2.heartbeat.display = function(packet, parent, length)
  return "Heartbeat"
end


-- Dissect: Heartbeat
nasdaq_ntxoptions_topofmarket_itch_v2_2.heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Messages: Branch

nasdaq_ntxoptions_topofmarket_itch_v2_2.messages = {}

-- Dispatch: Messages
nasdaq_ntxoptions_topofmarket_itch_v2_2.messages.dispatch = {
  [0] = nasdaq_ntxoptions_topofmarket_itch_v2_2.heartbeat.dissect,
  [65535] = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session.dissect,
}

-- Dissect: Messages
nasdaq_ntxoptions_topofmarket_itch_v2_2.messages.dissect = function(buffer, offset, packet, parent, message_count)
  local dissect = nasdaq_ntxoptions_topofmarket_itch_v2_2.messages.dispatch[message_count]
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
    offset = nasdaq_ntxoptions_topofmarket_itch_v2_2.message.dissect(buffer, offset, packet, parent, size_of_message, message_index)
  end
end

-- ***********************************************************************
-- Packet Header: Itch Mold Udp 64 Packet Header

nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header = {}

-- Size: Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.session.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.size

-- Display: Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Session: 10 Byte Ascii String
  index, session = nasdaq_ntxoptions_topofmarket_itch_v2_2.session.dissect(buffer, index, packet, parent)

  -- Sequence Number: 8 Byte Unsigned Fixed Width Integer
  index, sequence_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequence_number.dissect(buffer, index, packet, parent)

  -- Message Count: 2 Byte Unsigned Fixed Width Integer
  index, message_count = nasdaq_ntxoptions_topofmarket_itch_v2_2.message_count.dissect(buffer, index, packet, parent)

  -- Sequence base for the packet's messages
  nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_sequence = sequence_number

  return index
end

-- Dissect: Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Packet: Itch Mold Udp 64 Packet

nasdaq_ntxoptions_topofmarket_itch_v2_2.packet = {}

-- Verify required size of Udp packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.size
end

-- Dissect Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Packet Header: Struct of 3 fields
  index, packet_header = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Message Count
  local message_count = buffer(index - 2, 2):uint()

  -- Messages: Runtime Type with 3 branches
  index = nasdaq_ntxoptions_topofmarket_itch_v2_2.messages.dissect(buffer, index, packet, parent, message_count)

  return index
end

-- ***********************************************************************
-- End Of Session Packet: SoupBinTCP server signals end of session; client may now disconnect.
-- Carries no payload

nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session_packet = {}

-- Display: End Of Session Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session_packet.display = function(packet, parent, length)
  return "End Of Session Packet"
end


-- Dissect: End Of Session Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat Packet: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_heartbeat_packet = {}

-- Display: Server Heartbeat Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_heartbeat_packet.display = function(packet, parent, length)
  return "Server Heartbeat Packet"
end


-- Dissect: Server Heartbeat Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Replay Sequence Message: The End of replay Sequence message reflects the sequence number
-- at the time replay of existing messages is complete.

nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message = {}

-- Size: End Of Replay Sequence Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.size

-- Display: End Of Replay Sequence Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Replay Sequence Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- End Of Replay Sequence Number: Alphanumeric
  index, end_of_replay_sequence_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Replay Sequence Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.end_of_replay_sequence_message, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message.dispatch = {
  ["S"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.system_event_message.dissect,
  ["R"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.derivative_directory_message.dissect,
  ["H"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.trading_action_message.dissect,
  ["q"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_short_form_message.dissect,
  ["Q"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_and_ask_update_long_form_message.dissect,
  ["b"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.dissect,
  ["B"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.dissect,
  ["T"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.trade_report_message.dissect,
  ["X"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.broken_trade_report_message.dissect,
  ["M"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_replay_sequence_message.dissect,
  ["a"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_short_form_message.dissect,
  ["A"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.best_bid_or_ask_update_long_form_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.current)
      end
      local value = flow.sequence.next
      if value ~= nil then
        if memo == nil then
          memo = {}
          flow.sequence.frames[packet.number] = memo
        end
        memo[#memo + 1] = value
        flow.sequence.next = value + 1
        if show.sequences then
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_frame ~= packet.number or nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence >= #memo then
          nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_frame = packet.number
          nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence = 0
        end
        nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence = nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence + 1
        local value = memo[nasdaq_ntxoptions_topofmarket_itch_v2_2.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 12 values
  index, sequenced_message_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 10 branches
  index = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_ntxoptions_topofmarket_itch_v2_2.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_payload = {}

-- Dispatch: Server Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.dissect,
  ["A"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_accepted_packet.dissect,
  ["J"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_rejected_packet.dissect,
  ["S"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.sequenced_data_packet.dissect,
  ["H"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_heartbeat_packet.dissect,
  ["Z"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.end_of_session_packet.dissect,
}

-- Dissect: Server Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.size

-- Display: Server Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Server Packet: SoupBinTCP Packet sent by the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
  end
  nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_topofmarket_itch_v2_2.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request Packet: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_ntxoptions_topofmarket_itch_v2_2.logout_request_packet = {}

-- Display: Logout Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.logout_request_packet.display = function(packet, parent, length)
  return "Logout Request Packet"
end


-- Dissect: Logout Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.logout_request_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.logout_request_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat Packet: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_heartbeat_packet = {}

-- Display: Client Heartbeat Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_heartbeat_packet.display = function(packet, parent, length)
  return "Client Heartbeat Packet"
end


-- Dissect: Client Heartbeat Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_heartbeat_packet.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_heartbeat_packet.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.username.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.password.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_ntxoptions_topofmarket_itch_v2_2.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_ntxoptions_topofmarket_itch_v2_2.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_ntxoptions_topofmarket_itch_v2_2.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_payload = {}

-- Dispatch: Client Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_payload.dispatch = {
  ["+"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.debug_packet.dissect,
  ["L"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.login_request_packet.dissect,
  ["U"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_heartbeat_packet.dissect,
  ["O"] = nasdaq_ntxoptions_topofmarket_itch_v2_2.logout_request_packet.dissect,
}

-- Dissect: Client Payload
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.size =
  nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.size + 
  nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.size

-- Display: Client Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_ntxoptions_topofmarket_itch_v2_2.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.size then
    return -DESEGMENT_ONE_MORE_SEGMENT
  end

  -- Parse runtime size
  local current = buffer(index, 2):uint() + 2

  -- Check if enough bytes remain
  if remaining < current then
    return -(current - remaining)
  end

  return remaining, current
end

-- ***********************************************************************
-- Client Packet: SoupBinTCP Packet sent by the client

nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_ntxoptions_topofmarket_itch_v2_2.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.init()
  nasdaq_ntxoptions_topofmarket_itch_v2_2.accepted_sequence_number.current = nil
  nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.current = nil
  nasdaq_ntxoptions_topofmarket_itch_v2_2.conversation.flows = {}
end

-- Connection roles for Nasdaq NtxOptions TopOfMarket Itch 2.2: Client is the initiator, Server is the acceptor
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
nasdaq_ntxoptions_topofmarket_itch_v2_2.role = function(packet, buffer)
  if omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.acceptor_port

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

  if omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.prefs.swap_sides then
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
nasdaq_ntxoptions_topofmarket_itch_v2_2.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NtxOptions TopOfMarket Itch 2.2
function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.name

  if packet.port_type == 2 then
    local role = nasdaq_ntxoptions_topofmarket_itch_v2_2.role(packet, buffer)

    if role == "initiator" then
      -- Dissect protocol
      local protocol = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2, buffer(), omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.description, "("..buffer:len().." Bytes)")
      return nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.dissect(buffer, packet, protocol)
    end

    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2, buffer(), omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.description, "("..buffer:len().." Bytes)")
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.dissect(buffer, packet, protocol)
  end

  if packet.port_type == 3 then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_ntxoptions_topofmarket_itch_v2_2, buffer(), omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.description, "("..buffer:len().." Bytes)")
    return nasdaq_ntxoptions_topofmarket_itch_v2_2.packet.dissect(buffer, packet, protocol)
  end
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local client_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if client_packet_type == "+" then
    return true
  end

  -- Login Request Packet
  if client_packet_type == "L" then
    return true
  end

  -- Unsequenced Data Packet
  if client_packet_type == "U" then
    return true
  end

  -- Client Heartbeat Packet
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request Packet
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.fingerprint = function(buffer)
  if buffer:len() < 3 then
    return false
  end

  local server_packet_type = buffer(2, 1):string()

  -- Debug Packet
  if server_packet_type == "+" then
    return true
  end

  -- Login Accepted Packet
  if server_packet_type == "A" then
    return true
  end

  -- Login Rejected Packet
  if server_packet_type == "J" then
    return true
  end

  -- Sequenced Data Packet
  if server_packet_type == "S" then
    return true
  end

  -- Server Heartbeat Packet
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session Packet
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NtxOptions TopOfMarket Itch 2.2 (Tcp)
local function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_ntxoptions_topofmarket_itch_v2_2.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2
  omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions TopOfMarket Itch 2.2 (Tcp)
local function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_ntxoptions_topofmarket_itch_v2_2.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2
  omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions TopOfMarket Itch 2.2 (Udp)
local function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_udp_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_ntxoptions_topofmarket_itch_v2_2.packet.requiredsize(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2
  omi_nasdaq_ntxoptions_topofmarket_itch_v2_2.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NtxOptions TopOfMarket Itch 2.2 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_ntxoptions_topofmarket_itch_v2_2.role(packet)
  local initiator = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_ntxoptions_topofmarket_itch_v2_2.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_ntxoptions_topofmarket_itch_v2_2.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NtxOptions TopOfMarket Itch 2.2
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2:register_heuristic("tcp", omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_tcp_heuristic)
omi_nasdaq_ntxoptions_topofmarket_itch_v2_2:register_heuristic("udp", omi_nasdaq_ntxoptions_topofmarket_itch_v2_2_udp_heuristic)

-- Register Nasdaq NtxOptions TopOfMarket Itch 2.2 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2)

-- Register Nasdaq NtxOptions TopOfMarket Itch 2.2 for Decode As
local udp_table = DissectorTable.get("udp.port")
udp_table:add_for_decode_as(omi_nasdaq_ntxoptions_topofmarket_itch_v2_2)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.2
--   Date: Friday, August 30, 2024
--   Specification: Nasdaq_Texas_Options_Top_of_Market.pdf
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
