-----------------------------------------------------------------------
-- Lua Script Wireshark Dissector
--
-- Please see end of file for rules and regulations
-----------------------------------------------------------------------

-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Protocol
local omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4 = Proto("Omi.Nasdaq.NordicDerivatives.DepthOfBook.Glimpse.v2.22.4", "Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4")

-- Protocol table
local nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4 = {}

-----------------------------------------------------------------------
-- Declare Protocol Fields
-----------------------------------------------------------------------

-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Fields
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_sequence_number = ProtoField.new("Accepted Sequence Number", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.acceptedsequencenumber", ftypes.UINT64, nil, nil, nil, "The sequence number in ASCII of the next Sequenced Message to be sent. Left padded with spaces.")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_session = ProtoField.new("Accepted Session", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.acceptedsession", ftypes.STRING, nil, nil, nil, "The session ID of the session that is now logged into. Left padded with spaces.")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.block_lot_size = ProtoField.new("Block Lot Size", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.blocklotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represents an odd lot for the order book (the document repeats the Odd Lot Size wording for this block lot field). NOTE: A value of 0 indicates that this lot type is undefined for the order book")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_packet_type = ProtoField.new("Packet Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.clientpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.convert_to_aggressive = ProtoField.new("Convert To Aggressive", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.converttoaggressive", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x1000, "Convert to aggressive, if locked market (value 4096)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.debug_text = ProtoField.new("Debug Text", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.debugtext", ftypes.STRING, nil, nil, nil, "Free form human readable text")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.exchange_order_type = ProtoField.new("Exchange Order Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.exchangeordertype", ftypes.STRING, nil, nil, nil, "Additional order attributes. Applicable types may be defined by the marketplace. The field is a bit map, multiple values may be set simultaneously; 0 = Not applicable")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.fill_and_kill_immediately = ProtoField.new("Fill And Kill Immediately", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.fillandkillimmediately", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0400, "Fill-and-kill immediately (value 1024)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.financial_product = ProtoField.new("Financial Product", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.financialproduct", ftypes.UINT8, nil, nil, nil, "Financial product of the order book")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.firm_color_disabled = ProtoField.new("Firm Color Disabled", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.firmcolordisabled", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0800, "Firm color disabled (value 2048)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.force = ProtoField.new("Force", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.force", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0001, "Force (value 1)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.isin = ProtoField.new("Isin", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.isin", ftypes.STRING, nil, nil, nil, "ISIN code identifying security")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_ratio = ProtoField.new("Leg 1 Ratio", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg1ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_side = ProtoField.new("Leg 1 Side", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg1side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_symbol = ProtoField.new("Leg 1 Symbol", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg1symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_ratio = ProtoField.new("Leg 2 Ratio", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg2ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_side = ProtoField.new("Leg 2 Side", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg2side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_symbol = ProtoField.new("Leg 2 Symbol", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg2symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_ratio = ProtoField.new("Leg 3 Ratio", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg3ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_side = ProtoField.new("Leg 3 Side", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg3side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_symbol = ProtoField.new("Leg 3 Symbol", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg3symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_ratio = ProtoField.new("Leg 4 Ratio", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg4ratio", ftypes.UINT32, nil, nil, nil, "Leg ratio")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_side = ProtoField.new("Leg 4 Side", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg4side", ftypes.STRING, nil, nil, nil, "Leg side. Values: B = As Defined, C = Opposite")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_symbol = ProtoField.new("Leg 4 Symbol", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.leg4symbol", ftypes.STRING, nil, nil, nil, "Leg Symbol")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.long_name = ProtoField.new("Long Name", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.longname", ftypes.STRING, nil, nil, nil, "Human-readable long name of security")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.lot_type = ProtoField.new("Lot Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.lottype", ftypes.UINT8, nil, nil, nil, "Lot Type. Values: 0 = Undefined, 1 = Odd Lot, 2 = Round Lot, 3 = Block Lot, 4 = All or None Lot")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.market_bid = ProtoField.new("Market Bid", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.marketbid", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0004, "Market Bid (value 4)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.nanoseconds = ProtoField.new("Nanoseconds", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.nanoseconds", ftypes.UINT32, nil, nil, nil, "Timestamp - Nanoseconds. Nanoseconds portion of the timestamp")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.nominal_value = ProtoField.new("Nominal Value", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.nominalvalue", ftypes.UINT64)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.number_of_decimals_in_nominal_value = ProtoField.new("Number Of Decimals In Nominal Value", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.numberofdecimalsinnominalvalue", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals in Nominal Value")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.number_of_decimals_in_price = ProtoField.new("Number Of Decimals In Price", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.numberofdecimalsinprice", ftypes.UINT16, nil, nil, nil, "This value defines the number of decimals used in price for this order book. NOTE: A value of 256 means that the instrument is traded in fractions (each fraction is 1/256)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.odd_lot_size = ProtoField.new("Odd Lot Size", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.oddlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the number of securities that represent an odd lot for the order book. NOTE: A value of 0 indicates that this lot type is undefined for the order book")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_id = ProtoField.new("Order Book Id", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.orderbookid", ftypes.UINT32, nil, nil, nil, "Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may be reused for new instruments")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_position = ProtoField.new("Order Book Position", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.orderbookposition", ftypes.UINT32, nil, nil, nil, "Rank within order book. See Appendix A, How to Build an Order Book View")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_id = ProtoField.new("Order Id", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.orderid", ftypes.UINT64, nil, nil, nil, "The identifier assigned to the new order. NOTE: The number is only unique per Order book and side")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.override_crossing = ProtoField.new("Override Crossing", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.overridecrossing", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0010, "Override Crossing (value 16)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.packet_length = ProtoField.new("Packet Length", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.packetlength", ftypes.UINT16, nil, nil, nil, "Length of data message not including this field")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.participant_id = ProtoField.new("Participant Id", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.participantid", ftypes.STRING, nil, nil, nil, "Market participant identifier associated with the entered order")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.password = ProtoField.new("Password", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.password", ftypes.STRING, nil, nil, nil, "Login password")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price = ProtoField.new("Price", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.price", ftypes.INT32, nil, nil, nil, "The display price of the new order. See Data Types for field processing notes")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_from = ProtoField.new("Price From", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.pricefrom", ftypes.INT32, nil, nil, nil, "Start of price range for this entry")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_stabilization = ProtoField.new("Price Stabilization", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.pricestabilization", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0008, "Price Stabilization (value 8)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_to = ProtoField.new("Price To", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.priceto", ftypes.INT32, nil, nil, nil, "End of price range for this entry. Zero (0) means infinity")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.quantity = ProtoField.new("Quantity", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.quantity", ftypes.UINT64, nil, nil, nil, "The visible quantity of the order. NOTE: Orders with an undisclosed quantity will have this field set to 0")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reject_reason_code = ProtoField.new("Reject Reason Code", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.rejectreasoncode", ftypes.STRING, nil, nil, nil, "Login Reject Codes")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_sequence_number = ProtoField.new("Requested Sequence Number", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.requestedsequencenumber", ftypes.UINT64, nil, nil, nil, "Specifies the next sequence number in ASCII the client wants to receive upon connection, or 0 to start receiving the most recently generated message.")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_session = ProtoField.new("Requested Session", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.requestedsession", ftypes.STRING, nil, nil, nil, "Specifies the session the client would like to log into, or all blanks to log into the currently active session.")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reserved_bits_14_to_16 = ProtoField.new("Reserved Bits 14 To 16", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.reservedbits14to16", ftypes.UINT16, nil, base.DEC, 0xE000, "Reserved, values 8192 and above are not stated")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reserved_bits_7_to_10 = ProtoField.new("Reserved Bits 7 To 10", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.reservedbits7to10", ftypes.UINT16, nil, base.DEC, 0x03C0, "Reserved, values 64 through 512 are not stated")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.round_lot_size = ProtoField.new("Round Lot Size", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.roundlotsize", ftypes.UINT32, nil, nil, nil, "Indicates the quantity that represents a round lot for the issue")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second_utc = ProtoField.new("Second", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.second.utc", ftypes.ABSOLUTE_TIME, nil, base.UTC, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second = ProtoField.new("Second", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.second", ftypes.ABSOLUTE_TIME, nil, base.LOCAL, nil, "Unix time (number of seconds since 1970-01-01 00:00:00 UTC)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequence_number = ProtoField.new("Sequence Number", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.sequencenumber", ftypes.STRING, nil, nil, nil, "Genium INET ITCH SoupBinTCP sequence number when the snapshot was taken. To be used when logging in to the SoupBinTCP ITCH feed. NOTE: While GLIMPSE is a binary feed, the SoupBinTCP uses ASCII characters to represent the sequence number")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_message_type = ProtoField.new("Sequenced Message Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.sequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying sequenced message type")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_packet_type = ProtoField.new("Packet Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.serverpackettype", ftypes.STRING, nil, nil, nil, "Code identifying this packet type sent by the server")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.short_sell = ProtoField.new("Short Sell", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.shortsell", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0002, "Short Sell (value 2)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.side = ProtoField.new("Side", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.side", ftypes.STRING, nil, nil, nil, "The type of order. Values: B = buy order, S = sell order")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.state_name = ProtoField.new("State Name", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.statename", ftypes.STRING, nil, nil, nil, "Name of Order Book State")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.symbol = ProtoField.new("Symbol", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.symbol", ftypes.STRING, nil, nil, nil, "Security short name")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.tick_size = ProtoField.new("Tick Size", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.ticksize", ftypes.INT64, nil, nil, nil, "Tick Size for the given price range")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.trading_currency = ProtoField.new("Trading Currency", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.tradingcurrency", ftypes.STRING)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.undisclosed = ProtoField.new("Undisclosed", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.undisclosed", ftypes.UINT16, {[0]="No", [1]="Yes"}, base.DEC, 0x0020, "Undisclosed (value 32)")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_message = ProtoField.new("Unsequenced Message", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.unsequencedmessage", ftypes.BYTES, nil, nil, nil, "The unsequenced (client to server) message carried by the packet, opaque bytes unless an application source dispatches it")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_message_type = ProtoField.new("Unsequenced Message Type", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.unsequencedmessagetype", ftypes.STRING, nil, nil, nil, "Value identifying unsequenced message type")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.username = ProtoField.new("Username", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.username", ftypes.STRING, nil, nil, nil, "Session username")

-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Framing
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_packet = ProtoField.new("Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.clientpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_packet_header = ProtoField.new("Packet Header", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.clientpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.clientsoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_packet = ProtoField.new("Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.serverpacket", ftypes.STRING, nil, nil, nil, "SoupBinTCP Packet sent by the server")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_packet_header = ProtoField.new("Packet Header", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.serverpacketheader", ftypes.STRING, nil, nil, nil, "Packet header of a packet sent by the server")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_soup_bin_tcp_packet = ProtoField.new("Soup Bin Tcp Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.serversoupbintcppacket", ftypes.STRING, nil, nil, nil, "Soup Bin Tcp Packet sent by the server")

-- Nasdaq NordicDerivatives DepthOfBook 2.22.4 Application Messages
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.add_order_mpid_attribution = ProtoField.new("Add Order Mpid Attribution", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.addordermpidattribution", ftypes.STRING, nil, nil, nil, "Add Order Message. Indicates that a new order has been accepted by the Genium INET Trading system and was added to the displayable book. Generated for attributed orders and quotations")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.add_order_no_mpid_attribution = ProtoField.new("Add Order No Mpid Attribution", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.addordernompidattribution", ftypes.STRING, nil, nil, nil, "Add Order Message. Indicates that a new order has been accepted by the Genium INET Trading system and was added to the displayable book. Generated for unattributed orders")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.combination_order_book_directory = ProtoField.new("Combination Order Book Directory", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.combinationorderbookdirectory", ftypes.STRING, nil, nil, nil, "Specialized directory message used when Combination order books are traded in the marketplace. It represents both standard combinations defined by the exchange and tailor-made combinations created by members. Intra-day transmissions may occur when new combination order books are added, typically for tailor-made combinations")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.end_of_snapshot_message = ProtoField.new("End Of Snapshot Message", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.endofsnapshotmessage", ftypes.STRING, nil, nil, nil, "Returns the current ITCH sequence number to be used when connecting to the ITCH feed. To maintain a real-time order display, firms should begin to process real-time Genium INET ITCH messages beginning with the sequence number stated in this snapshot message + 1")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_directory = ProtoField.new("Order Book Directory", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.orderbookdirectory", ftypes.STRING, nil, nil, nil, "At the start of each trading day, Order book directory messages are disseminated for all active securities, including halted securities, in the Genium INET Trading system. Intra-day transmissions of this message may occur when new order books are added to the system; updates to existing order books may also be represented by intra-day Order book Directory messages")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_state_message = ProtoField.new("Order Book State Message", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.orderbookstatemessage", ftypes.STRING, nil, nil, nil, "The Order book state message relays information on state changes")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.seconds_message = ProtoField.new("Seconds Message", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.secondsmessage", ftypes.STRING, nil, nil, nil, "This message is sent every second for which at least one message is being generated. The message contains the number of seconds since the start of 1970-01-01 00:00:00 UTC, also called Unix Time")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.tick_size_table_entry = ProtoField.new("Tick Size Table Entry", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.ticksizetableentry", ftypes.STRING, nil, nil, nil, "Contains information on a tick size for a price range. Together, all Tick Size messages with the same order book ID form a complete Tick Size Table. The number of decimals in prices are given by the Order Book Directory message for this order book")

-- Nasdaq NordicDerivatives DepthOfBook 2.22.4 Session Messages
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_heartbeat = ProtoField.new("Client Heartbeat", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.clientheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.debug_packet = ProtoField.new("Debug Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.debugpacket", ftypes.STRING, nil, nil, nil, "Debug packets are intended to provide human readable text that may aid in debugging problems")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.end_of_session = ProtoField.new("End Of Session", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.endofsession", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server signals end of session; client may now disconnect. Carries no payload")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_accepted_packet = ProtoField.new("Login Accepted Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.loginacceptedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends a Login Accepted Packet in response to receiving a valid Login Request from the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_rejected_packet = ProtoField.new("Login Rejected Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.loginrejectedpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP server sends this packet in response to an invalid Login Request Packet from the client")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_request_packet = ProtoField.new("Login Request Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.loginrequestpacket", ftypes.STRING, nil, nil, nil, "The SoupBinTCP client must send a Login Request Packet immediately upon establishing a new TCP/IP socket connection to the server")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.logout_request = ProtoField.new("Logout Request", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.logoutrequest", ftypes.BYTES, nil, nil, nil, "SoupBinTCP client requests session logout; server completes any in-flight messages then closes. Carries no payload")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_data_packet = ProtoField.new("Sequenced Data Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.sequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Sequenced Data Packets act as an envelope to carry the actual sequenced data messages that are transferred from the server to the client. Each Sequenced Data Packet carries one message from the higher-lever protocol")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_heartbeat = ProtoField.new("Server Heartbeat", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.serverheartbeat", ftypes.BYTES, nil, nil, nil, "SoupBinTCP server sends a heartbeat to indicate the connection is alive; carries no payload")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_data_packet = ProtoField.new("Unsequenced Data Packet", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.unsequenceddatapacket", ftypes.STRING, nil, nil, nil, "The Unsequenced Data Packets act as an envelope to carry the actual data messages that are transferred from the client to the server")

-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Generated Fields
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_data_packet_sequence_number = ProtoField.new("Sequenced Data Packet Sequence Number", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.sequenceddatapacketsequencenumber", ftypes.UINT64)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.timestamp = ProtoField.new("Timestamp", "nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.timestamp", ftypes.UINT64)

-----------------------------------------------------------------------
-- Declare Protocol Expert Info
-----------------------------------------------------------------------

omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.not_a_number = ProtoExpert.new("nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.notanumber", "Ascii digits field holding no number", expert.group.PROTOCOL, expert.severity.WARN)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.undecoded = ProtoExpert.new("nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.undecoded", "Fields run past the size the wire gives them", expert.group.MALFORMED, expert.severity.ERROR)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.trailing_bytes = ProtoExpert.new("nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.trailingbytes", "Bytes remain past the fields within the size the wire gives them", expert.group.UNDECODED, expert.severity.WARN)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.packet_length_too_small = ProtoExpert.new("nasdaq.nordicderivatives.depthofbook.glimpse.v2.22.4.packetlengthtoosmall", "Packet Length too small to reach the end of its Client Packet Header", expert.group.MALFORMED, expert.severity.ERROR)

-----------------------------------------------------------------------
-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Formatting
-----------------------------------------------------------------------

-- timestamp format
local timestamp_format_enum = {
  { 1, "Raw", 0 },
  { 2, "DateTime Local", 2 },
  { 3, "DateTime Utc", 3 }
}

-- 0=Raw, 1=Time of Day, 2=DateTime Local, 3=DateTime Utc, 4=DateTime Zone
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format = 3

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

-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Element Dissection Options
show.application_messages = true
show.structs = true
show.headers = true
show.session_messages = true
show.sequences = true

-- Register Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Show Options
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.acceptor_port = Pref.uint("Acceptor Port", 0, "Port the acceptor listens on; 0 resolves each frame's role from its conversation")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.assume_role = Pref.enum("Assume Role", 0, "Connection role assumed for every frame, for captures that start mid conversation", role_enum, false)
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.swap_sides = Pref.bool("Swap Sides", false, "The first frame seen of each conversation was the acceptor's, not the initiator's; for captures that start mid conversation")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_application_messages = Pref.bool("Show Application Messages", show.application_messages, "Parse and add Application Messages to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_structs = Pref.bool("Show Structs", show.structs, "Parse and add Structs to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_headers = Pref.bool("Show Headers", show.headers, "Parse and add Headers to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_session_messages = Pref.bool("Show Session Messages", show.session_messages, "Parse and add Session Messages to protocol tree")
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_sequences = Pref.bool("Show Sequence Numbers", show.sequences, "Show each message's own feed sequence number in the protocol tree")

omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.timestamp_format = Pref.enum("Timestamp Format", 3, "Display format for this protocol's timestamps", timestamp_format_enum, false)

-- Handle changed preferences
function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs_changed()

  -- Check if preferences have changed
  if show.application_messages ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_application_messages then
    show.application_messages = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_application_messages
  end
  if show.headers ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_headers then
    show.headers = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_headers
  end
  if show.session_messages ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_session_messages then
    show.session_messages = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_session_messages
  end
  if show.structs ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_structs then
    show.structs = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_structs
  end
  if show.sequences ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_sequences then
    show.sequences = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.show_sequences
  end
  if nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format ~= omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.timestamp_format then
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.timestamp_format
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
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation = {}
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.flows = {}

-- Revisit replay cursor for stream sequences: which frame is being
-- re-dissected and which memoized occurrence within it is next
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_frame = nil
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence = 0

-- Conversation key for the current packet (src/dst tuple)
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.key = function(packet)
  return string.format("%s|%s|%s|%s", tostring(packet.src), packet.src_port, tostring(packet.dst), packet.dst_port)
end


-- Get/create our protocol's data record for the current packet's flow
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.data = function(packet)
  local key = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.key(packet)
  local data = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.flows[key]
  if data == nil then
    data = { accepted_sequence_number = { last = nil, frames = {} }, second = { last = nil, frames = {} }, sequence = { next = nil, frames = {} } }
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.flows[key] = data
  end
  return data
end


-- Handle to the current packet's conversation data
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current = nil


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
-- Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 Fields
-----------------------------------------------------------------------

-- ***********************************************************************
-- Accepted Sequence Number: The sequence number in ASCII of the next Sequenced Message to be sent.
-- Left padded with spaces.

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number = {}

-- Size: Accepted Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.size = 20

-- Display: Accepted Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.display = function(value)
  return "Accepted Sequence Number: "..value
end

-- Dissect: Accepted Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_sequence_number, range, value, "Accepted Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.not_a_number, "Accepted Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Accepted Session: The session ID of the session that is now logged into. Left padded with spaces.

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session = {}

-- Size: Accepted Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.size = 10

-- Display: Accepted Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.display = function(value)
  return "Accepted Session: "..value
end

-- Dissect: Accepted Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.accepted_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Block Lot Size: Indicates the number of securities that represents an odd lot for the order book
-- (the document repeats the Odd Lot Size wording for this block lot field). NOTE: A value of 0
-- indicates that this lot type is undefined for the order book

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size = {}

-- Size: Block Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.size = 4

-- Parse: Block Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.parse = TvbRange.uint

-- Display: Block Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.display = function(value)
  return "Block Lot Size: "..value
end

-- Dissect: Block Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.block_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Client Packet Type: Code identifying this packet type sent by the client

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type = {}

-- Size: Client Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.size = 1

-- Parse: Client Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.parse = TvbRange.string

-- Display: Client Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["L"] = "Packet Type: Login Request Packet (L)",
  ["U"] = "Packet Type: Unsequenced Data Packet (U)",
  ["R"] = "Packet Type: Client Heartbeat Packet (R)",
  ["O"] = "Packet Type: Logout Request Packet (O)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Client Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Debug Text: Free form human readable text

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_text = {}

-- Display: Debug Text
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_text.display = function(value)
  return "Debug Text: "..value
end

-- Dissect runtime sized field: Debug Text
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_text.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:string()
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_text.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.debug_text, range, value, display)

  return offset + size, value
end

-- ***********************************************************************
-- Financial Product: Financial product of the order book

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product = {}

-- Size: Financial Product
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.size = 1

-- Parse: Financial Product
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.parse = TvbRange.uint

-- Display: Financial Product
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.labels = {
  [1] = "Financial Product: Option (1)",
  [2] = "Financial Product: Forward (2)",
  [3] = "Financial Product: Future (3)",
  [4] = "Financial Product: Fra (4)",
  [5] = "Financial Product: Cash (5)",
  [6] = "Financial Product: Payment (6)",
  [7] = "Financial Product: Exchange Rate (7)",
  [8] = "Financial Product: Interest Rate Swap (8)",
  [9] = "Financial Product: Repo (9)",
  [10] = "Financial Product: Synthetic Box Leg Or Reference (10)",
  [11] = "Financial Product: Standard Combination (11)",
  [12] = "Financial Product: Guarantee (12)",
  [13] = "Financial Product: Otc General (13)",
  [14] = "Financial Product: Equity Warrant (14)",
  [15] = "Financial Product: Security Lending (15)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.labels[value] or "Financial Product: Unknown("..value..")"
end

-- Dissect: Financial Product
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.financial_product, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Isin: ISIN code identifying security

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin = {}

-- Size: Isin
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.size = 12

-- Display: Isin
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.display = function(value)
  return "Isin: "..value
end

-- Dissect: Isin
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.isin, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio = {}

-- Size: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.size = 4

-- Parse: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.parse = TvbRange.uint

-- Display: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.display = function(value)
  return "Leg 1 Ratio: "..value
end

-- Dissect: Leg 1 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side = {}

-- Size: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.size = 1

-- Parse: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.parse = TvbRange.string

-- Display: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.labels = {
  ["B"] = "Leg 1 Side: As Defined (B)",
  ["C"] = "Leg 1 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.labels[value] or "Leg 1 Side: Unknown("..value..")"
end

-- Dissect: Leg 1 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 1 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol = {}

-- Size: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.size = 32

-- Display: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.display = function(value)
  return "Leg 1 Symbol: "..value
end

-- Dissect: Leg 1 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_1_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio = {}

-- Size: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.size = 4

-- Parse: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.parse = TvbRange.uint

-- Display: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.display = function(value)
  return "Leg 2 Ratio: "..value
end

-- Dissect: Leg 2 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side = {}

-- Size: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.size = 1

-- Parse: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.parse = TvbRange.string

-- Display: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.labels = {
  ["B"] = "Leg 2 Side: As Defined (B)",
  ["C"] = "Leg 2 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.labels[value] or "Leg 2 Side: Unknown("..value..")"
end

-- Dissect: Leg 2 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 2 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol = {}

-- Size: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.size = 32

-- Display: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.display = function(value)
  return "Leg 2 Symbol: "..value
end

-- Dissect: Leg 2 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_2_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio = {}

-- Size: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.size = 4

-- Parse: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.parse = TvbRange.uint

-- Display: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.display = function(value)
  return "Leg 3 Ratio: "..value
end

-- Dissect: Leg 3 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side = {}

-- Size: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.size = 1

-- Parse: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.parse = TvbRange.string

-- Display: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.labels = {
  ["B"] = "Leg 3 Side: As Defined (B)",
  ["C"] = "Leg 3 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.labels[value] or "Leg 3 Side: Unknown("..value..")"
end

-- Dissect: Leg 3 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 3 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol = {}

-- Size: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.size = 32

-- Display: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.display = function(value)
  return "Leg 3 Symbol: "..value
end

-- Dissect: Leg 3 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_3_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Ratio: Leg ratio

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio = {}

-- Size: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.size = 4

-- Parse: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.parse = TvbRange.uint

-- Display: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.display = function(value)
  return "Leg 4 Ratio: "..value
end

-- Dissect: Leg 4 Ratio
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_ratio, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Side: Leg side. Values: B = As Defined, C = Opposite

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side = {}

-- Size: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.size = 1

-- Parse: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.parse = TvbRange.string

-- Display: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.labels = {
  ["B"] = "Leg 4 Side: As Defined (B)",
  ["C"] = "Leg 4 Side: Opposite (C)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.labels[value] or "Leg 4 Side: Unknown("..value..")"
end

-- Dissect: Leg 4 Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Leg 4 Symbol: Leg Symbol

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol = {}

-- Size: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.size = 32

-- Display: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.display = function(value)
  return "Leg 4 Symbol: "..value
end

-- Dissect: Leg 4 Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.leg_4_symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Long Name: Human-readable long name of security

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name = {}

-- Size: Long Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.size = 32

-- Display: Long Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.display = function(value)
  return "Long Name: "..value
end

-- Dissect: Long Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.long_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Lot Type: Lot Type. Values: 0 = Undefined, 1 = Odd Lot, 2 = Round Lot, 3 = Block Lot, 4 = All or
-- None Lot

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type = {}

-- Size: Lot Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.size = 1

-- Parse: Lot Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.parse = TvbRange.uint

-- Display: Lot Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.labels = {
  [0] = "Lot Type: Undefined (0)",
  [1] = "Lot Type: Odd Lot (1)",
  [2] = "Lot Type: Round Lot (2)",
  [3] = "Lot Type: Block Lot (3)",
  [4] = "Lot Type: All Or None Lot (4)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.labels[value] or "Lot Type: Unknown("..value..")"
end

-- Dissect: Lot Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.lot_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nanoseconds: Timestamp - Nanoseconds. Nanoseconds portion of the timestamp

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds = {}

-- Size: Nanoseconds
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size = 4

-- Parse: Nanoseconds
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.parse = TvbRange.uint

-- Display: Nanoseconds
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.display = function(value)
  return "Nanoseconds: "..value
end

-- Dissect: Nanoseconds
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.nanoseconds, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Nominal Value

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value = {}

-- Size: Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.size = 8

-- Parse: Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.parse = TvbRange.uint64

-- Display: Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.display = function(value)
  return "Nominal Value: "..value
end

-- Dissect: Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Nominal Value: This value defines the number of decimals in Nominal Value

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value = {}

-- Size: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.size = 2

-- Parse: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.parse = TvbRange.uint

-- Display: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.display = function(value)
  return "Number Of Decimals In Nominal Value: "..value
end

-- Dissect: Number Of Decimals In Nominal Value
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.number_of_decimals_in_nominal_value, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Number Of Decimals In Price: This value defines the number of decimals used in price for this
-- order book. NOTE: A value of 256 means that the instrument is traded in fractions (each fraction
-- is 1/256)

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price = {}

-- Size: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.size = 2

-- Parse: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.parse = TvbRange.uint

-- Display: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.display = function(value)
  return "Number Of Decimals In Price: "..value
end

-- Dissect: Number Of Decimals In Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.number_of_decimals_in_price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Odd Lot Size: Indicates the number of securities that represent an odd lot for the order book.
-- NOTE: A value of 0 indicates that this lot type is undefined for the order book

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size = {}

-- Size: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.size = 4

-- Parse: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.parse = TvbRange.uint

-- Display: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.display = function(value)
  return "Odd Lot Size: "..value
end

-- Dissect: Odd Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.odd_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Id: Denotes the primary identifier of an order book. NOTE: Expired Order book IDs may
-- be reused for new instruments

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id = {}

-- Size: Order Book Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size = 4

-- Parse: Order Book Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.parse = TvbRange.uint

-- Display: Order Book Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.display = function(value)
  return "Order Book Id: "..value
end

-- Dissect: Order Book Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Book Position: Rank within order book. See Appendix A, How to Build an Order Book View

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position = {}

-- Size: Order Book Position
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.size = 4

-- Parse: Order Book Position
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.parse = TvbRange.uint

-- Display: Order Book Position
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.display = function(value)
  return "Order Book Position: "..value
end

-- Dissect: Order Book Position
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_position, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Order Id: The identifier assigned to the new order. NOTE: The number is only unique per Order
-- book and side

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id = {}

-- Size: Order Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.size = 8

-- Parse: Order Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.parse = TvbRange.uint64

-- Display: Order Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.display = function(value)
  return "Order Id: "..value
end

-- Dissect: Order Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Packet Length: Length of data message not including this field

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length = {}

-- Size: Packet Length
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.size = 2

-- Parse: Packet Length
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.parse = TvbRange.uint

-- Display: Packet Length
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.display = function(value)
  return "Packet Length: "..value
end

-- Dissect: Packet Length
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.packet_length, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Participant Id: Market participant identifier associated with the entered order

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id = {}

-- Size: Participant Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.size = 7

-- Display: Participant Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.display = function(value)
  return "Participant Id: "..value
end

-- Dissect: Participant Id
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.participant_id, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Password: Login password

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password = {}

-- Size: Password
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.size = 10

-- Display: Password
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.display = function(value)
  return "Password: "..value
end

-- Dissect: Password
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.password, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price: The display price of the new order. See Data Types for field processing notes

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price = {}

-- Size: Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.size = 4

-- Parse: Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.parse = TvbRange.int

-- Display: Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price: Market Order"
  end

  return "Price: "..value
end

-- Dissect: Price
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price From: Start of price range for this entry

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from = {}

-- Size: Price From
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.size = 4

-- Parse: Price From
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.parse = TvbRange.int

-- Display: Price From
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price From: No Price"
  end

  return "Price From: "..value
end

-- Dissect: Price From
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_from, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Price To: End of price range for this entry. Zero (0) means infinity

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to = {}

-- Size: Price To
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.size = 4

-- Parse: Price To
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.parse = TvbRange.int

-- Display: Price To
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.display = function(value)
  -- Check if field has value
  if value == -2147483648 then
    return "Price To: No Price"
  end

  return "Price To: "..value
end

-- Dissect: Price To
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_to, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Quantity: The visible quantity of the order. NOTE: Orders with an undisclosed quantity will have
-- this field set to 0

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity = {}

-- Size: Quantity
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.size = 8

-- Parse: Quantity
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.parse = TvbRange.uint64

-- Display: Quantity
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.display = function(value)
  return "Quantity: "..value
end

-- Dissect: Quantity
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.quantity, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Reject Reason Code: Login Reject Codes

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code = {}

-- Size: Reject Reason Code
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.size = 1

-- Parse: Reject Reason Code
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.parse = TvbRange.string

-- Display: Reject Reason Code
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.labels = {
  ["A"] = "Reject Reason Code: Not Authorized (A)",
  ["S"] = "Reject Reason Code: Session Not Available (S)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.labels[value] or "Reject Reason Code: Unknown("..value..")"
end

-- Dissect: Reject Reason Code
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reject_reason_code, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Sequence Number: Specifies the next sequence number in ASCII the client wants to
-- receive upon connection, or 0 to start receiving the most recently generated message.

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number = {}

-- Size: Requested Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.size = 20

-- Display: Requested Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.display = function(value)
  return "Requested Sequence Number: "..value
end

-- Dissect: Requested Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.size
  local range = buffer(offset, length)
  local value = ascii_to_uint64(range:string())

  -- Blank digits hold no value
  if range:raw() == string.rep("\32", length) then
    value = UInt64.new("0")
    tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_sequence_number, range, value, "Requested Sequence Number: No Value")
    return offset + length, value
  end

  if value == nil then
    value = UInt64.new("0")
    local item = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_sequence_number, range, value, "Requested Sequence Number: Not Applicable")
    item:add_proto_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.not_a_number, "Requested Sequence Number is not a number: '"..range:string().."'")
    return offset + length, value
  end

  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Requested Session: Specifies the session the client would like to log into, or all blanks to log
-- into the currently active session.

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session = {}

-- Size: Requested Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.size = 10

-- Display: Requested Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.display = function(value)
  return "Requested Session: "..value
end

-- Dissect: Requested Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.size
  local range = buffer(offset, length)
  local value = trim_left_spaces(range:string())
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.requested_session, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Round Lot Size: Indicates the quantity that represents a round lot for the issue

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size = {}

-- Size: Round Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.size = 4

-- Parse: Round Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.parse = TvbRange.uint

-- Display: Round Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.display = function(value)
  return "Round Lot Size: "..value
end

-- Dissect: Round Lot Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.round_lot_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Second: Unix time (number of seconds since 1970-01-01 00:00:00 UTC)

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second = {}

-- Size: Second
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.size = 4

-- Parse: Second
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.parse = TvbRange.uint

-- Store: Second
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.current = nil

-- Generated: Second
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.generated = function(value, range, packet, parent)
  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second
  if nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format == 3 then field = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second_utc end
  local second = tree.add(parent, field, range, NSTime.new(value, 0))
  tree.set_generated(second)
end

-- Dissect: Second
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.parse(range)

  -- The preference picks the field declared in its time base
  local field = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second
  if nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format == 3 then field = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.second_utc end

  local seconds = value
  local nanos = 0
  tree.add(parent, field, range, NSTime.new(seconds, nanos))

  return offset + length, value
end

-- ***********************************************************************
-- Sequence Number: Genium INET ITCH SoupBinTCP sequence number when the snapshot was taken. To be
-- used when logging in to the SoupBinTCP ITCH feed. NOTE: While GLIMPSE is a binary feed, the
-- SoupBinTCP uses ASCII characters to represent the sequence number

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number = {}

-- Size: Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.size = 20

-- Display: Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.display = function(value)
  return "Sequence Number: "..value
end

-- Dissect: Sequence Number
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequence_number, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Sequenced Message Type: Value identifying sequenced message type

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type = {}

-- Size: Sequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.size = 1

-- Parse: Sequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.parse = TvbRange.string

-- Display: Sequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.labels = {
  ["T"] = "Sequenced Message Type: Seconds Message (T)",
  ["R"] = "Sequenced Message Type: Order Book Directory (R)",
  ["M"] = "Sequenced Message Type: Combination Order Book Directory (M)",
  ["L"] = "Sequenced Message Type: Tick Size Table Entry (L)",
  ["O"] = "Sequenced Message Type: Order Book State Message (O)",
  ["A"] = "Sequenced Message Type: Add Order No Mpid Attribution (A)",
  ["F"] = "Sequenced Message Type: Add Order Mpid Attribution (F)",
  ["G"] = "Sequenced Message Type: End Of Snapshot Message (G)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.labels[value] or "Sequenced Message Type: Unknown("..value..")"
end

-- Dissect: Sequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Server Packet Type: Code identifying this packet type sent by the server

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type = {}

-- Size: Server Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.size = 1

-- Parse: Server Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.parse = TvbRange.string

-- Display: Server Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.labels = {
  ["+"] = "Packet Type: Debug Packet (+)",
  ["A"] = "Packet Type: Login Accepted Packet (A)",
  ["J"] = "Packet Type: Login Rejected Packet (J)",
  ["S"] = "Packet Type: Sequenced Data Packet (S)",
  ["H"] = "Packet Type: Server Heartbeat Packet (H)",
  ["Z"] = "Packet Type: End Of Session Packet (Z)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.labels[value] or "Packet Type: Unknown("..value..")"
end

-- Dissect: Server Packet Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_packet_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Side: The type of order. Values: B = buy order, S = sell order

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side = {}

-- Size: Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.size = 1

-- Parse: Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.parse = TvbRange.string

-- Display: Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.labels = {
  ["B"] = "Side: Buy (B)",
  ["S"] = "Side: Sell (S)",
}

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.display = function(value)
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.labels[value] or "Side: Unknown("..value..")"
end

-- Dissect: Side
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.parse(range, ENC_ISO_8859_1)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.side, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- State Name: Name of Order Book State

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name = {}

-- Size: State Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.size = 20

-- Display: State Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.display = function(value)
  return "State Name: "..value
end

-- Dissect: State Name
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.state_name, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Symbol: Security short name

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol = {}

-- Size: Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.size = 32

-- Display: Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.display = function(value)
  return "Symbol: "..value
end

-- Dissect: Symbol
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.symbol, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Tick Size: Tick Size for the given price range

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size = {}

-- Size: Tick Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.size = 8

-- Parse: Tick Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.parse = TvbRange.int64

-- Display: Tick Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.display = function(value)
  return "Tick Size: "..value
end

-- Dissect: Tick Size
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.tick_size, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Trading Currency

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency = {}

-- Size: Trading Currency
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.size = 3

-- Display: Trading Currency
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.display = function(value)
  return "Trading Currency: "..value
end

-- Dissect: Trading Currency
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string(ENC_ISO_8859_1))
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.trading_currency, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Unsequenced Message: The unsequenced (client to server) message carried by the packet, opaque
-- bytes unless an application source dispatches it

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message = {}

-- Display: Unsequenced Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message.display = function(value)
  return "Unsequenced Message: "..value
end

-- Dissect runtime sized field: Unsequenced Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message.dissect = function(buffer, offset, packet, parent, size)
  local range = buffer(offset, size)
  local value = range:bytes():tohex(false, " ")
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message.display(value, packet, parent, size)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_message, range, range:raw(), display)

  return offset + size, value
end

-- ***********************************************************************
-- Unsequenced Message Type: Value identifying unsequenced message type

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type = {}

-- Size: Unsequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.size = 1

-- Parse: Unsequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.parse = TvbRange.string

-- Display: Unsequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.display = function(value)
  return "Unsequenced Message Type: "..value
end

-- Dissect: Unsequenced Message Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.size
  local range = buffer(offset, length)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_message_type, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Username: Session username

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username = {}

-- Size: Username
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.size = 6

-- Display: Username
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.display = function(value)
  return "Username: "..value
end

-- Dissect: Username
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.dissect = function(buffer, offset, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.size
  local range = buffer(offset, length)
  local value = trim_right_spaces(range:string())
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.display(value, buffer, offset, packet, parent)

  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.username, range, value, display)

  return offset + length, value
end

-- ***********************************************************************
-- Timestamp

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp = {}

-- Translate: Timestamp
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.translate = function(nanoseconds, stored_second)
  return UInt64.new(stored_second) * 1000000000 + nanoseconds
end

-- Display: Timestamp
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.display = function(nanoseconds, stored_second)
  -- An offset the Field epoch leaves unbounded carries whole seconds of its own
  local seconds = stored_second + math.floor(nanoseconds / 1000000000)
  local fraction = nanoseconds % 1000000000

  local format = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format == 3 and "!%Y-%m-%d %H:%M:%S." or "%Y-%m-%d %H:%M:%S."
  return "Timestamp: "..os.date(format, seconds)..string.format("%09d", fraction)
end

-- Composite: Timestamp
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.composite = function(buffer, offset, stored_second, packet, parent)
  local length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size
  local range = buffer(offset, length)
  local nanoseconds = range:uint()
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.translate(nanoseconds, stored_second)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.display(nanoseconds, stored_second, packet)
  parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.timestamp, range, value, display)

  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.generated(stored_second, range, packet, parent)

  display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.display(nanoseconds)
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.nanoseconds, range, nanoseconds, display)

  return offset + length, value
end

-- Dissect: Timestamp
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect = function(buffer, offset, packet, parent)
  if nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp_format ~= 0 then
    local stored_second = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.current

    if stored_second ~= nil then
      return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.composite(buffer, offset, stored_second, packet, parent)
    end
  end

  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.dissect(buffer, offset, packet, parent)
end


-----------------------------------------------------------------------
-- Dissect Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4
-----------------------------------------------------------------------

-- ***********************************************************************
-- End Of Session: SoupBinTCP server signals end of session; client may now disconnect. Carries no
-- payload

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_session = {}

-- Display: End Of Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_session.display = function(packet, parent, length)
  return "End Of Session"
end


-- Dissect: End Of Session
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_session.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_session.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Server Heartbeat: SoupBinTCP server sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_heartbeat = {}

-- Display: Server Heartbeat
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_heartbeat.display = function(packet, parent, length)
  return "Server Heartbeat"
end


-- Dissect: Server Heartbeat
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- End Of Snapshot Message: Returns the current ITCH sequence number to be used when connecting to
-- the ITCH feed. To maintain a real-time order display, firms should begin to process real-time
-- Genium INET ITCH messages beginning with the sequence number stated in this snapshot message + 1

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message = {}

-- Size: End Of Snapshot Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.size

-- Display: End Of Snapshot Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: End Of Snapshot Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Sequence Number: Alpha
  index, sequence_number = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: End Of Snapshot Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.end_of_snapshot_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Exchange Order Type: Additional order attributes. Applicable types may be defined by the
-- marketplace. The field is a bit map, multiple values may be set simultaneously; 0 = Not
-- applicable

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type = {}

-- Size: Exchange Order Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.size = 2

-- Parse: Exchange Order Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.parse = TvbRange.uint

-- Display: Exchange Order Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.display = function(range, value, packet, parent)
  local flags = {}

  -- Is Force flag set?
  if bit.band(value, 0x0001) ~= 0 then
    flags[#flags + 1] = "Force"
  end
  -- Is Short Sell flag set?
  if bit.band(value, 0x0002) ~= 0 then
    flags[#flags + 1] = "Short Sell"
  end
  -- Is Market Bid flag set?
  if bit.band(value, 0x0004) ~= 0 then
    flags[#flags + 1] = "Market Bid"
  end
  -- Is Price Stabilization flag set?
  if bit.band(value, 0x0008) ~= 0 then
    flags[#flags + 1] = "Price Stabilization"
  end
  -- Is Override Crossing flag set?
  if bit.band(value, 0x0010) ~= 0 then
    flags[#flags + 1] = "Override Crossing"
  end
  -- Is Undisclosed flag set?
  if bit.band(value, 0x0020) ~= 0 then
    flags[#flags + 1] = "Undisclosed"
  end
  -- Is Fill And Kill Immediately flag set?
  if bit.band(value, 0x0400) ~= 0 then
    flags[#flags + 1] = "Fill And Kill Immediately"
  end
  -- Is Firm Color Disabled flag set?
  if bit.band(value, 0x0800) ~= 0 then
    flags[#flags + 1] = "Firm Color Disabled"
  end
  -- Is Convert To Aggressive flag set?
  if bit.band(value, 0x1000) ~= 0 then
    flags[#flags + 1] = "Convert To Aggressive"
  end

  return table.concat(flags, "|")
end

-- Dissect Bit Fields: Exchange Order Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.bits = function(range, value, packet, parent)

  -- Force: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.force, range, value)

  -- Short Sell: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.short_sell, range, value)

  -- Market Bid: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.market_bid, range, value)

  -- Price Stabilization: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.price_stabilization, range, value)

  -- Override Crossing: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.override_crossing, range, value)

  -- Undisclosed: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.undisclosed, range, value)

  -- Reserved Bits 7 To 10: 4 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reserved_bits_7_to_10, range, value)

  -- Fill And Kill Immediately: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.fill_and_kill_immediately, range, value)

  -- Firm Color Disabled: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.firm_color_disabled, range, value)

  -- Convert To Aggressive: 1 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.convert_to_aggressive, range, value)

  -- Reserved Bits 14 To 16: 3 Bit
  tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.reserved_bits_14_to_16, range, value)
end

-- Dissect: Exchange Order Type
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.dissect = function(buffer, offset, packet, parent)
  local size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.size
  local range = buffer(offset, size)
  local value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.parse(range)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.display(range, value, packet, parent)
  local element = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.exchange_order_type, range, display)

  if show.structs then
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.bits(range, value, packet, element)
  end

  return offset + size, value
end

-- ***********************************************************************
-- Add Order Mpid Attribution: Add Order Message. Indicates that a new order has been accepted by
-- the Genium INET Trading system and was added to the displayable book. Generated for attributed
-- orders and quotations

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution = {}

-- Size: Add Order Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.size

-- Display: Add Order Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.dissect(buffer, index, packet, parent)

  -- Exchange Order Type: Struct of 11 fields
  index, exchange_order_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.dissect(buffer, index, packet, parent)

  -- Participant Id: Alpha
  index, participant_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.participant_id.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.add_order_mpid_attribution, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Add Order No Mpid Attribution: Add Order Message. Indicates that a new order has been accepted by
-- the Genium INET Trading system and was added to the displayable book. Generated for unattributed
-- orders

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution = {}

-- Size: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.size

-- Display: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Id: Numeric
  index, order_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_id.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Side: Alpha
  index, side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.side.dissect(buffer, index, packet, parent)

  -- Order Book Position: Numeric
  index, order_book_position = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_position.dissect(buffer, index, packet, parent)

  -- Quantity: Numeric
  index, quantity = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.quantity.dissect(buffer, index, packet, parent)

  -- Price: Price
  index, price = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price.dissect(buffer, index, packet, parent)

  -- Exchange Order Type: Struct of 11 fields
  index, exchange_order_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.exchange_order_type.dissect(buffer, index, packet, parent)

  -- Lot Type: Numeric
  index, lot_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.lot_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Add Order No Mpid Attribution
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.add_order_no_mpid_attribution, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book State Message: The Order book state message relays information on state changes

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message = {}

-- Size: Order Book State Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.size

-- Display: Order Book State Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book State Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- State Name: Alpha
  index, state_name = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.state_name.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book State Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_state_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Tick Size Table Entry: Contains information on a tick size for a price range. Together, all Tick
-- Size messages with the same order book ID form a complete Tick Size Table. The number of decimals
-- in prices are given by the Order Book Directory message for this order book

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry = {}

-- Size: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.size

-- Display: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Tick Size: Price
  index, tick_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size.dissect(buffer, index, packet, parent)

  -- Price From: Price
  index, price_from = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_from.dissect(buffer, index, packet, parent)

  -- Price To: Price
  index, price_to = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.price_to.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Tick Size Table Entry
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.tick_size_table_entry, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Combination Order Book Directory: Specialized directory message used when Combination order books
-- are traded in the marketplace. It represents both standard combinations defined by the exchange
-- and tailor-made combinations created by members. Intra-day transmissions may occur when new
-- combination order books are added, typically for tailor-made combinations

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory = {}

-- Size: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.size

-- Display: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.dissect(buffer, index, packet, parent)

  -- Leg 1 Symbol: Alpha
  index, leg_1_symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_symbol.dissect(buffer, index, packet, parent)

  -- Leg 1 Side: Alpha
  index, leg_1_side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_side.dissect(buffer, index, packet, parent)

  -- Leg 1 Ratio: Numeric
  index, leg_1_ratio = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_1_ratio.dissect(buffer, index, packet, parent)

  -- Leg 2 Symbol: Alpha
  index, leg_2_symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_symbol.dissect(buffer, index, packet, parent)

  -- Leg 2 Side: Alpha
  index, leg_2_side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_side.dissect(buffer, index, packet, parent)

  -- Leg 2 Ratio: Numeric
  index, leg_2_ratio = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_2_ratio.dissect(buffer, index, packet, parent)

  -- Leg 3 Symbol: Alpha
  index, leg_3_symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_symbol.dissect(buffer, index, packet, parent)

  -- Leg 3 Side: Alpha
  index, leg_3_side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_side.dissect(buffer, index, packet, parent)

  -- Leg 3 Ratio: Numeric
  index, leg_3_ratio = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_3_ratio.dissect(buffer, index, packet, parent)

  -- Leg 4 Symbol: Alpha
  index, leg_4_symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_symbol.dissect(buffer, index, packet, parent)

  -- Leg 4 Side: Alpha
  index, leg_4_side = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_side.dissect(buffer, index, packet, parent)

  -- Leg 4 Ratio: Numeric
  index, leg_4_ratio = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.leg_4_ratio.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Combination Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.combination_order_book_directory, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Order Book Directory: At the start of each trading day, Order book directory messages are
-- disseminated for all active securities, including halted securities, in the Genium INET Trading
-- system. Intra-day transmissions of this message may occur when new order books are added to the
-- system; updates to existing order books may also be represented by intra-day Order book Directory
-- messages

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory = {}

-- Size: Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nanoseconds.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.size

-- Display: Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Nanoseconds: Numeric
  index, nanoseconds = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.timestamp.dissect(buffer, index, packet, parent)

  -- Order Book Id: Numeric
  index, order_book_id = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_id.dissect(buffer, index, packet, parent)

  -- Symbol: Alpha
  index, symbol = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.symbol.dissect(buffer, index, packet, parent)

  -- Long Name: Alpha
  index, long_name = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.long_name.dissect(buffer, index, packet, parent)

  -- Isin: Alpha
  index, isin = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.isin.dissect(buffer, index, packet, parent)

  -- Financial Product: Numeric
  index, financial_product = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.financial_product.dissect(buffer, index, packet, parent)

  -- Trading Currency: Alpha
  index, trading_currency = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.trading_currency.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Price: Numeric
  index, number_of_decimals_in_price = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_price.dissect(buffer, index, packet, parent)

  -- Number Of Decimals In Nominal Value: Numeric
  index, number_of_decimals_in_nominal_value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.number_of_decimals_in_nominal_value.dissect(buffer, index, packet, parent)

  -- Odd Lot Size: Numeric
  index, odd_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.odd_lot_size.dissect(buffer, index, packet, parent)

  -- Round Lot Size: Numeric
  index, round_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.round_lot_size.dissect(buffer, index, packet, parent)

  -- Block Lot Size: Numeric
  index, block_lot_size = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.block_lot_size.dissect(buffer, index, packet, parent)

  -- Nominal Value: Numeric
  index, nominal_value = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.nominal_value.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Order Book Directory
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.order_book_directory, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Seconds Message: This message is sent every second for which at least one message is being
-- generated. The message contains the number of seconds since the start of 1970-01-01 00:00:00 UTC,
-- also called Unix Time

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message = {}

-- Size: Seconds Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.size

-- Display: Seconds Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Seconds Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Second: Numeric
  index, second = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.dissect(buffer, index, packet, parent)

  -- Store Second Value
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.current = second

  if not packet.visited then
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current.second.last = second
  end

  return index
end

-- Dissect: Seconds Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.dissect = function(buffer, offset, packet, parent)
  if show.application_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.seconds_message, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Sequenced Message: The sequenced (server to client) message carried by the packet, opaque bytes
-- unless an application source dispatches it

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message = {}

-- Dispatch: Sequenced Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message.dispatch = {
  ["T"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.seconds_message.dissect,
  ["R"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_directory.dissect,
  ["M"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.combination_order_book_directory.dissect,
  ["L"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.tick_size_table_entry.dissect,
  ["O"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.order_book_state_message.dissect,
  ["A"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_no_mpid_attribution.dissect,
  ["F"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.add_order_mpid_attribution.dissect,
  ["G"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_snapshot_message.dissect,
}

-- Dissect: Sequenced Message
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message.dissect = function(buffer, offset, packet, parent, sequenced_message_type)
  local dissect = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message.dispatch[sequenced_message_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Sequenced Data Packet: The Sequenced Data Packets act as an envelope to carry the actual
-- sequenced data messages that are transferred from the server to the client. Each Sequenced Data
-- Packet carries one message from the higher-lever protocol

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet = {}

-- Read runtime size of: Sequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Sequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Sequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local index = offset

  -- Implicit Sequenced Data Packet Sequence Number
  local flow = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current
  if flow ~= nil then
    local memo = flow.sequence.frames[packet.number]
    if not packet.visited then
      if flow.sequence.next == nil then
        flow.sequence.next = tonumber(nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.current)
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
          local sequence = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    else
      if memo ~= nil and #memo > 0 then
        if nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_frame ~= packet.number or nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence >= #memo then
          nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_frame = packet.number
          nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence = 0
        end
        nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence + 1
        local value = memo[nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.stream_occurrence]
        if show.sequences and value ~= nil then
          local sequence = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_data_packet_sequence_number, UInt64.new(value))
          tree.set_generated(sequence)
        end
      end
    end
  end

  -- Sequenced Message Type: 1 Byte Ascii String Enum with 8 values
  index, sequenced_message_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message_type.dissect(buffer, index, packet, parent)

  -- Sequenced Message: Runtime Type with 8 branches
  index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_message.dissect(buffer, index, packet, parent, sequenced_message_type)

  return index
end

-- Dissect: Sequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_sequenced_data_packet)
  local size_of_sequenced_data_packet = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_sequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.sequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)
    tree.set_len(parent, size_of_sequenced_data_packet)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.fields(buffer, offset, packet, parent, size_of_sequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Rejected Packet: The SoupBinTCP server sends this packet in response to an invalid Login
-- Request Packet from the client

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet = {}

-- Size: Login Rejected Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.size

-- Display: Login Rejected Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Rejected Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Reject Reason Code: 1 Byte Ascii String Enum with 2 values
  index, reject_reason_code = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.reject_reason_code.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Rejected Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_rejected_packet, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Login Accepted Packet: The SoupBinTCP server sends a Login Accepted Packet in response to
-- receiving a valid Login Request from the client

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet = {}

-- Size: Login Accepted Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.size

-- Display: Login Accepted Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Accepted Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Accepted Session: 10 Byte Ascii String
  index, accepted_session = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_session.dissect(buffer, index, packet, parent)

  -- Accepted Sequence Number: 20 Byte Ascii String
  index, accepted_sequence_number = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.dissect(buffer, index, packet, parent)

  -- Store Accepted Sequence Number Value
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.current = accepted_sequence_number

  if not packet.visited then
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current.accepted_sequence_number.last = accepted_sequence_number
  end

  return index
end

-- Dissect: Login Accepted Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_accepted_packet, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Debug Packet: Debug packets are intended to provide human readable text that may aid in debugging
-- problems

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet = {}

-- Calculate size of: Debug Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.size = function(buffer, offset)
  local index = 0

  -- Parse runtime size of: Debug Text
  local packet_length = buffer(offset + index - 3, 2):uint()
  index = index + packet_length - 1

  return index
end

-- Display: Debug Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Debug Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Debug Text
  local size_of_debug_text = packet_length - 1

  -- Debug Text: 0 Byte Ascii String
  index, debug_text = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_text.dissect(buffer, index, packet, parent, size_of_debug_text)

  return index
end

-- Dissect: Debug Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.debug_packet, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Payload: Branch

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_payload = {}

-- Dispatch: Server Payload
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_payload.dispatch = {
  ["+"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.dissect,
  ["A"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_accepted_packet.dissect,
  ["J"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_rejected_packet.dissect,
  ["S"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.sequenced_data_packet.dissect,
  ["H"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_heartbeat.dissect,
  ["Z"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.end_of_session.dissect,
}

-- Dissect: Server Payload
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_payload.dissect = function(buffer, offset, packet, parent, server_packet_type)
  local dissect = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_payload.dispatch[server_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Server Packet Header: Packet header of a packet sent by the server

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header = {}

-- Size: Server Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.size

-- Display: Server Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.dissect(buffer, index, packet, parent)

  -- Server Packet Type: 1 Byte Ascii String Enum with 6 values
  index, server_packet_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Server Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_packet_header, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Server Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the server

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet = {}

-- Display: Server Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Server Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset

  -- Server Packet Header: Struct of 2 fields
  index, server_packet_header = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Server Packet Type
  local server_packet_type = buffer(index - 1, 1):string()

  -- Server Payload: Runtime Type with 6 branches
  index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_payload.dissect(buffer, index, packet, parent, server_packet_type)

  return index
end

-- Dissect: Server Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
  local index = offset + size_of_server_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.server_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_server_soup_bin_tcp_packet)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_server_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.undecoded, "Server Soup Bin Tcp Packet does not decode within its "..size_of_server_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Server Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_server_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Server Soup Bin Tcp Packet
local server_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.size then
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

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet = {}

-- Verify required size of Tcp packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet_header.size
end

-- Dissect Server Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.dissect = function(buffer, packet, parent)
  -- establish frame context from the conversation's stored values
  local data = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.data(packet)
  if not packet.visited then
    data.accepted_sequence_number.frames[packet.number] = data.accepted_sequence_number.last
    data.second.frames[packet.number] = data.second.last
  end
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.current = data.accepted_sequence_number.frames[packet.number]
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.current = data.second.frames[packet.number]
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current = data

  local index = 0

  -- Dependency for Server Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Server Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_server_soup_bin_tcp_packet = server_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_server_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.packet_length_too_small, "Server Soup Bin Tcp Packet of "..size_of_server_soup_bin_tcp_packet.." bytes ends inside its Server Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_server_soup_bin_tcp_packet):tvb()
      index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_server_soup_bin_tcp_packet)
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
-- Logout Request: SoupBinTCP client requests session logout; server completes any in-flight
-- messages then closes. Carries no payload

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.logout_request = {}

-- Display: Logout Request
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.logout_request.display = function(packet, parent, length)
  return "Logout Request"
end


-- Dissect: Logout Request
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.logout_request.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.logout_request.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Client Heartbeat: SoupBinTCP client sends a heartbeat to indicate the connection is alive;
-- carries no payload

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_heartbeat = {}

-- Display: Client Heartbeat
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_heartbeat.display = function(packet, parent, length)
  return "Client Heartbeat"
end


-- Dissect: Client Heartbeat
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_heartbeat.dissect = function(buffer, offset, packet, parent)
  local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_heartbeat.display(packet, parent, 0)
  packet.cols.info = display

  return offset
end

-- ***********************************************************************
-- Unsequenced Data Packet: The Unsequenced Data Packets act as an envelope to carry the actual data
-- messages that are transferred from the client to the server

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet = {}

-- Read runtime size of: Unsequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.size = function(buffer, offset)
  local index = offset

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  return packet_length - 1
end

-- Display: Unsequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Unsequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.fields = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local index = offset

  -- Unsequenced Message Type: 1 Byte Ascii String
  index, unsequenced_message_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message_type.dissect(buffer, index, packet, parent)

  -- Dependency element: Packet Length
  local packet_length = buffer(offset - 3, 2):uint()

  -- Runtime Size Of: Unsequenced Message
  local size_of_unsequenced_message = packet_length - 2

  -- Unsequenced Message: 0 Byte
  index, unsequenced_message = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_message.dissect(buffer, index, packet, parent, size_of_unsequenced_message)

  return index
end

-- Dissect: Unsequenced Data Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.dissect = function(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
  local size_of_unsequenced_data_packet = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.size(buffer, offset)
  local index = offset + size_of_unsequenced_data_packet

  -- Optionally add group/struct element to protocol tree
  if show.session_messages then
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.unsequenced_data_packet, buffer(offset, 0))
    local current = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)
    tree.set_len(parent, size_of_unsequenced_data_packet)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.fields(buffer, offset, packet, parent, size_of_unsequenced_data_packet)

    return index
  end
end

-- ***********************************************************************
-- Login Request Packet: The SoupBinTCP client must send a Login Request Packet immediately upon
-- establishing a new TCP/IP socket connection to the server

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet = {}

-- Size: Login Request Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.size

-- Display: Login Request Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Login Request Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Username: 6 Byte Ascii String
  index, username = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.username.dissect(buffer, index, packet, parent)

  -- Password: 10 Byte Ascii String
  index, password = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.password.dissect(buffer, index, packet, parent)

  -- Requested Session: 10 Byte Ascii String
  index, requested_session = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_session.dissect(buffer, index, packet, parent)

  -- Requested Sequence Number: 20 Byte Ascii String
  index, requested_sequence_number = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.requested_sequence_number.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Login Request Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.dissect = function(buffer, offset, packet, parent)
  if show.session_messages then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.login_request_packet, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Payload: Branch

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_payload = {}

-- Dispatch: Client Payload
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_payload.dispatch = {
  ["+"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.debug_packet.dissect,
  ["L"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.login_request_packet.dissect,
  ["U"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.unsequenced_data_packet.dissect,
  ["R"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_heartbeat.dissect,
  ["O"] = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.logout_request.dissect,
}

-- Dissect: Client Payload
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_payload.dissect = function(buffer, offset, packet, parent, client_packet_type)
  local dissect = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_payload.dispatch[client_packet_type]
  if dissect then
    return dissect(buffer, offset, packet, parent)
  end

  return offset
end

-- ***********************************************************************
-- Client Packet Header: Packet header of a packet sent by the client

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header = {}

-- Size: Client Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.size =
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.size + 
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.size

-- Display: Client Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.fields = function(buffer, offset, packet, parent)
  local index = offset

  -- Packet Length: 2 Byte Unsigned Fixed Width Integer
  index, packet_length = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.packet_length.dissect(buffer, index, packet, parent)

  -- Client Packet Type: 1 Byte Ascii String Enum with 5 values
  index, client_packet_type = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_type.dissect(buffer, index, packet, parent)

  return index
end

-- Dissect: Client Packet Header
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.dissect = function(buffer, offset, packet, parent)
  if show.headers then
    -- Optionally add element to protocol tree
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_packet_header, buffer(offset, 0))
    local index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.fields(buffer, offset, packet, parent)
    local length = index - offset
    tree.set_len(parent, length)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.display(packet, parent, length)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.fields(buffer, offset, packet, parent)
  end
end

-- ***********************************************************************
-- Client Soup Bin Tcp Packet: Soup Bin Tcp Packet sent by the client

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet = {}

-- Display: Client Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.display = function(packet, parent, length)
  return ""
end

-- Dissect Fields: Client Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.fields = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset

  -- Client Packet Header: Struct of 2 fields
  index, client_packet_header = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.dissect(buffer, index, packet, parent)

  -- Dependency element: Client Packet Type
  local client_packet_type = buffer(index - 1, 1):string()

  -- Client Payload: Runtime Type with 5 branches
  index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_payload.dissect(buffer, index, packet, parent, client_packet_type)

  return index
end

-- Dissect: Client Soup Bin Tcp Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.dissect = function(buffer, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
  local index = offset + size_of_client_soup_bin_tcp_packet

  -- Its fields read only its own bytes: a layout running past them is marked, not raised
  local bounded = buffer(0, math.min(index, buffer:len())):tvb()

  -- Optionally add group/struct element to protocol tree
  if show.structs then
    parent = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.fields.client_soup_bin_tcp_packet, buffer(offset, 0))
    local decoded, failure = pcall(nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end
    tree.set_len(parent, size_of_client_soup_bin_tcp_packet)
    local display = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.display(buffer, packet, parent)
    tree.append_text(parent, display)

    return index, parent
  else
    -- Skip element, add fields directly
    local decoded, failure = pcall(nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.fields, bounded, offset, packet, parent, size_of_client_soup_bin_tcp_packet)
    if not decoded then
      undecoded(failure, parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.undecoded, "Client Soup Bin Tcp Packet does not decode within its "..size_of_client_soup_bin_tcp_packet.." bytes")
    elseif failure < bounded:len() then
      parent:add_tvb_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.trailing_bytes, buffer(failure, bounded:len() - failure), "Client Soup Bin Tcp Packet reads "..(failure - offset).." of its "..size_of_client_soup_bin_tcp_packet.." bytes")
    end

    return index
  end
end

-- Remaining Bytes For: Client Soup Bin Tcp Packet
local client_soup_bin_tcp_packet_bytes_remaining = function(buffer, index, available)
  -- Calculate the number of bytes remaining
  local remaining = available - index

  -- Check if packet size can be read
  if remaining < nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.size then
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

nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet = {}

-- Verify required size of Tcp packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.requiredsize = function(buffer)
  return buffer:len() >= nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet_header.size
end

-- Dissect Client Packet
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.dissect = function(buffer, packet, parent)
  local index = 0

  -- Dependency for Client Soup Bin Tcp Packet
  local end_of_payload = buffer:len()

  -- Client Soup Bin Tcp Packet: Struct of 2 fields
  while index < end_of_payload do

    -- Are minimum number of bytes are available?
    local available, size_of_client_soup_bin_tcp_packet = client_soup_bin_tcp_packet_bytes_remaining(buffer, index, end_of_payload)

    -- Stop where the size cannot hold what it is read from: no frame after it can be found
    if available > 0 and size_of_client_soup_bin_tcp_packet < 3 then
      parent:add_proto_expert_info(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.experts.packet_length_too_small, "Client Soup Bin Tcp Packet of "..size_of_client_soup_bin_tcp_packet.." bytes ends inside its Client Packet Header")
      return end_of_payload
    end

    if available > 0 then
      -- Dissect this message within a buffer bounded to its own frame
      local frame = buffer(0, index + size_of_client_soup_bin_tcp_packet):tvb()
      index = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_soup_bin_tcp_packet.dissect(frame, index, packet, parent, size_of_client_soup_bin_tcp_packet)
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
function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.init()
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.accepted_sequence_number.current = nil
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.second.current = nil
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.current = nil
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.conversation.flows = {}
end

-- Connection roles for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4: Client is the initiator, Server is the acceptor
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
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.role = function(packet, buffer)
  if omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.assume_role == 1 then
    return "initiator"
  end

  if omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.assume_role == 2 then
    return "acceptor"
  end

  local acceptor_port = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.acceptor_port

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
    if buffer ~= nil and not nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.fingerprint(buffer) and nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.fingerprint(buffer) then
      swapped[key] = true
    end
  end

  local sender_initiated = initiators[key] == sender

  if omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.prefs.swap_sides then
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
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.swap = function(packet)
  local key = conversation(packet)
  swapped[key] = not swapped[key]
end


-- Dissector for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4
function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.dissector(buffer, packet, parent)
  -- Set protocol name
  packet.cols.protocol = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.name

  local role = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.role(packet, buffer)

  if role == "initiator" then
    -- Dissect protocol
    local protocol = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4, buffer(), omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.description, "("..buffer:len().." Bytes)")
    return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.dissect(buffer, packet, protocol)
  end

  -- Dissect protocol
  local protocol = tree.add(parent, omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4, buffer(), omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.description, "("..buffer:len().." Bytes)")
  return nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.dissect(buffer, packet, protocol)
end


-----------------------------------------------------------------------
-- Protocol Fingerprints
-----------------------------------------------------------------------

-- Fingerprint of Client Packet: would its message dispatch accept this frame?
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.fingerprint = function(buffer)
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

  -- Client Heartbeat
  if client_packet_type == "R" then
    return true
  end

  -- Logout Request
  if client_packet_type == "O" then
    return true
  end

  return false
end

-- Fingerprint of Server Packet: would its message dispatch accept this frame?
nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.fingerprint = function(buffer)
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

  -- Server Heartbeat
  if server_packet_type == "H" then
    return true
  end

  -- End Of Session
  if server_packet_type == "Z" then
    return true
  end

  return false
end


-----------------------------------------------------------------------
-- Protocol Heuristics
-----------------------------------------------------------------------

-- Dissector Heuristic for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 (Tcp)
local function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_initiator_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp client packet message dispatch
  if not nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.client_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4
  omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 (Tcp)
local function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_acceptor_heuristic(buffer, packet, parent)
  -- Verify packet length
  if not nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.requiredsize(buffer) then return false end

  -- Verify the frame matches this tcp server packet message dispatch
  if not nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.server_packet.fingerprint(buffer) then return false end

  -- Protocol is valid, set conversation and dissect this packet
  packet.conversation = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4
  omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.dissector(buffer, packet, parent)

  return true
end

-- Dissector Heuristic for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 (Tcp): apply the heuristic of the sender's connection role
local function omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_heuristic(buffer, packet, parent)
  local role = nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.role(packet)
  local initiator = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_initiator_heuristic
  local acceptor = omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_acceptor_heuristic

  local first, second = initiator, acceptor

  if role == "acceptor" then
    first, second = acceptor, initiator
  end

  if first(buffer, packet, parent) then
    return true
  end

  -- The other side may have sent this conversation's first frame: swap, and swap back if it cannot claim either
  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.swap(packet)

  if second(buffer, packet, parent) then
    return true
  end

  nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4.swap(packet)

  return false
end

-- Register Heuristics for Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4
omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4:register_heuristic("tcp", omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4_tcp_heuristic)

-- Register Nasdaq NordicDerivatives DepthOfBook Glimpse 2.22.4 for Decode As
local tcp_table = DissectorTable.get("tcp.port")
tcp_table:add_for_decode_as(omi_nasdaq_nordicderivatives_depthofbook_glimpse_v2_22_4)

-----------------------------------------------------------------------
-- Lua dissectors are an easily edited and modified cross-platform dissection solution.
-- Feel free to modify. Enjoy.
-----------------------------------------------------------------------
--
-- Protocol:
--   Organization: National Association of Securities Dealers Automated Quotations (Nasdaq)
--   Version: 2.22.4
--   Date: Wednesday, August 16, 2017
--   Specification: Nasdaq Nordic Genium INET GLIMPSE Protocol Specification (a2.22.4).pdf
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
